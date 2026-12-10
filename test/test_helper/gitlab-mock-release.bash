gitlab_request() {

    local mrSummaryFields; mrSummaryFields='
        "iid":1,
        "title":"Release 1.0",
        "state":"opened",
        "source_branch":"release/1.0",
        "web_url":"https://gitlab.example.net/my/project/-/merge_requests/1",
        "description":'"$(jq --null-input --arg d "$(gitlab_mr_description)" '$d')"'
    '

    case "$1" in
        "projects/my%2Fproject/merge_requests?state=all&view=simple&source_branch=feature%2Frel-one&order_by=created_at&sort=desc")
            echo '[
                {"iid":13, "state":"closed", "title":"Rel one (closed retry)", "web_url":"https://gitlab.example.net/my/project/-/merge_requests/13"},
                {"iid":12, "state":"opened", "title":"Rel one title",          "web_url":"https://gitlab.example.net/my/project/-/merge_requests/12"}
            ]'
            ;;

        "projects/my%2Fproject/merge_requests/42")
            echo '{"iid":42, "state":"merged", "title":"Rel two title", "web_url":"https://gitlab.example.net/my/project/-/merge_requests/42"}'
            ;;

        "projects/my%2Fproject/merge_requests?state=all&view=simple&source_branch=feature%2Frel-three&order_by=created_at&sort=desc")
            echo '[]'
            ;;

        "projects/my%2Fproject/merge_requests?state=opened&view=simple&source_branch=release/1.0")
            echo '[{'"$mrSummaryFields"'}]'
            ;;

        "projects/my%2Fproject/merge_requests/1")
            echo '{'"$mrSummaryFields"', "target_branch":"main"}'
            ;;

        *)
            echo "$1" >> mr-gitlab_request.log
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

gitlab_mr_description() {
    echo "# Release 1.0"
    echo
    echo "Release notes."
    echo
    echo "## Merge Requests"
    echo
    echo "* **[Rel one title](https://gitlab.example.net/my/project/-/merge_requests/12)**.."
    echo
    echo "## Notes"
    echo
    echo "Keep me."
}
