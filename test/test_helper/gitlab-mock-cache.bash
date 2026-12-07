
# Requested URLs are logged to a file: `run` executes in a subshell
git_mr_mock_requests="${BATS_TEST_TMPDIR}/gitlab-requests.log"

git_mr_mock_no_open_mr= # set to make the search find no open merge request

gitlab_mock_mr() {
    local iid=$1
    local state=$2
    echo '{
        "iid":'"$iid"',
        "state":"'"$state"'",
        "title":"My MR",
        "source_branch":"feature/AB-123-test-feature",
        "target_branch":"feature/base",
        "web_url":"https://gitlab.example.net/my/project/-/merge_requests/'"$iid"'"
    }'
}

gitlab_request() {
    echo "$1" >> "$git_mr_mock_requests"

    case "$1" in
        "projects/my%2Fproject/merge_requests?state=opened&view=simple&source_branch=feature/AB-123-test-feature")
            if [[ -n $git_mr_mock_no_open_mr ]]; then
                echo '[]'
            else
                echo "[$(gitlab_mock_mr 1 opened)]"
            fi
            ;;

        "projects/my%2Fproject/merge_requests/1")
            gitlab_mock_mr 1 opened
            ;;

        "projects/my%2Fproject/merge_requests/9")
            gitlab_mock_mr 9 merged
            ;;

        "projects/my%2Fproject/merge_requests/"[19]"/approvals")
            echo '{"approved":false, "approved_by":[], "approvals_required":0}'
            ;;

        "projects/my%2Fproject/merge_requests/"[19]"/discussions?per_page=100&page=1")
            echo '[]'
            ;;

        *)
            return 1
            ;;
    esac
}

# Irrelevant to test
mr_print_title () {
    return 0
}

# Irrelevant to test
mr_print_status () {
    return 0
}
