#!/usr/bin/env bash
set -x

cd /openedx/edx-platform

# Create test root folder, required for tests
mkdir -p test_root/log/ test_root/uploads/ test_root/data/

# Test EOL Modifications
DJANGO_SETTINGS_MODULE=lms.envs.test EDXAPP_TEST_MONGO_HOST=mongodb pytest --exitfirst --full-trace --verbose \
    openedx/core/djangoapps/user_api/accounts/tests/test_retirement_views.py \
    openedx/core/djangoapps/oauth_dispatch/tests/management_ui_urls.py \
    openedx/core/djangoapps/oauth_dispatch/tests/test_restricted_oauth2_provider_urls.py \
    lms/djangoapps/verify_student/tests/test_views.py \
    openedx/core/djangoapps/user_authn/tests/test_utils.py \
    openedx/core/djangoapps/user_authn/views/tests/test_logout.py \
    common/lib/capa/capa/tests/test_responsetypes.py \
    openedx/core/djangoapps/debug/tests/test_urls.py \
    openedx/features/course_experience/tests/views/test_course_home.py \
    lms/djangoapps/courseware/tests/test_courses.py \
    lms/djangoapps/instructor_task/tests/test_tasks_helper.py \
    lms/djangoapps/instructor_analytics/tests/test_basic.py \
    lms/djangoapps/certificates/tests/test_webview_views.py \
    lms/djangoapps/bulk_email/tests/ \
    lms/djangoapps/instructor/tests/ \
    common/djangoapps/util/tests/test_file.py \
    common/djangoapps/util/tests/test_sandboxing.py \
    lms/djangoapps/courseware/tests/test_module_render.py \
    lms/djangoapps/lti_provider/tests/test_signature_validator.py \
    lms/djangoapps/staticbook/tests.py
