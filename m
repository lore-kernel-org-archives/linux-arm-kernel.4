Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A2A3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 12:57:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GUcVF0lP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RGZZ+LiH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XpfbeyU9FqEmCsWmZHLbyIbnDSY1kg4odMcG7dhqp+I=; b=GUcVF0lP6LzazodOLx2uIpTR5W
	bB72yzne9VPYbYkiRedQm1HwOr8Wyx+MUd04WltU3nIz7IFOknQ75tmrtGBTL77AoqcxJjDqiSMnP
	SLANpnHl58bbV4S+q96BIL8TJQp4ucwBypHNK8GvPuq5BuxcX8SNkFJ0y1Kr8S/ddBHIkHCg2u/O1
	BLTZb+bUkT1TiW2vxKHMgDcptdghIPCB70GIAiBfteuYLmUhokpQC4+LPsqxui2AqKt7YxOuh3Fr2
	Ay0cavRAC+EWd0pSMpVgq+34Yln/QA/Vk6R/WudPeV8UzHCIcPqDNM3+qsphmzEA4fwBdYB21LwCs
	0SNPWOCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMfU-000000035I1-2a9m;
	Sat, 12 Dec 2026 12:57:41 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMfS-000000035Hd-0PHj
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 12:57:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2B07260546;
	Sat, 12 Dec 2026 12:57:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797080256;
	b=RCLvHd/GefU9pnnBGZB6zXXVzi/fvUVo0SfKpGQ9z1FkgeDIKWbuR+9LjqO+ac/OzaP8
	 Ly91pYiUgo1jc81Qb/bTncjZ0/6rwO1lTKPvBM2Ze2W2BsFQH3fsAuNdbq9rcWff8yxiy
	 AdyEgFKf2/fSUq2nMnxKiXy0cB0mRcEVnI2cNJgUDZ6FCdqB1Eb1/6cCSIdKqH48l49/S
	 9aGv3VZ//aqmPD3SKS399xaJSCOj8Q+29tVPzFBeQn3u+eohpjYSo4yeWx8mwbmyGEk3m
	 MEvqo+qedPzr6xaXs70mTRQVfxFCB7lhvgRFNS6ouqQ0FTT+SjbrRBPE80eIV8H8ewA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797080256;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=XpfbeyU9FqEmCsWmZHLbyIbnDSY1kg4odMcG7dhqp+I=;
	b=Haxaw4/3v7FgK+jfGBR/MFpJ9k5Jz6ZCxrGVr91KK8iuBnKAsN9UPMAQL+dGdudS6NXz
	 hmceq3h/S6B/WIThn5/Snac3lvUssUYUndltQ1bgZ2DVPRy0twakgA+GfAmGqtga66RSG
	 Yxs+olt3jr5T8xg1oYxfr/dlumTsyf1AQP14LP0r3Zid9SDP9OzgkCfIVS7NlmUpn4uTN
	 nqDEJprFUnh6XkKsPzr535dk8yUP3RjRQZYiPbOskT9Iv81oQ3/HKr8aHglBuLI+mcPQU
	 c+YaSlWdDjFBc3H3ImGXEHTPEO/+uEEWLNjLiExjyUjsmkPZHAjCBF7Qsqe85q9XSOA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5AF3C1F01562;
	Sat, 12 Dec 2026 12:57:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797080256;
	bh=XpfbeyU9FqEmCsWmZHLbyIbnDSY1kg4odMcG7dhqp+I=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=RGZZ+LiH9/3Ku/Mv4TwsGkE6X0S2jmz468AcJT/PJA1V6VOUMTJy6ZlPh3cvf0TtV
	 NDWXrqETmmC4I51x5kqMDq6E6AdnUjHcDg3Sqhpt8YzrOLBHyBXBxYcQBLe+4HXrhW
	 gCJYOw+3+khPFGYNDJfcswksCLQ1oQ74OsPfORNJbrZFETRSs4iyVrNTW9Z0ucuHFq
	 M6bRxHglYo7DvcVPZMCTKWwHqAa5UstkVAXtBbG4niaat9OrmenEXy0w/+6r9xA3zM
	 RlyRH42qqeqRIrorEzHTovahjEgqdiUITLTzwjbHy/cyD1Aw2Z7wmIOil6x3O4f9X2
	 Um7ZjAFBloYgA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B309452E5F;
	Sat, 12 Dec 2026 12:57:35 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sat, 12 Dec 2026 11:55:27 +0000
Subject: [PATCH 6.1.y] firmware: arm_scmi: Roll back partial protocol table
 registration
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-scmi-61-v1-1-554a2aa1fa3f@certik.com>
X-B4-Tracking: v=1; b=H4sIAC42HWsC/y2MSQ7CMAwAv1L5jAsOEAFfQRyyGGoEaRUXBKr6d
 xLgOKPRTKCchRUOzQSZn6LSpwK0aCB0Ll0YJRYGszKWDBnUcBe0hG7neBv3ZONmDaUeMp/l9T0
 dwbbUvuH00/rwVw5jvdTQO2X02aXQVaWc4tj3N6x++b/DPH8A/y4geJoAAAA=
X-Change-ID: 20261212-scmi-61-a8ae5d916d43
To: stable@vger.kernel.org
Cc: Sudeep Holla <sudeep.holla@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, 
 Cristian Marussi <cristian.marussi@arm.com>, arm-scmi@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797076527; l=2899;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=fSu0BTj5AbuhvdKJCOoEjis5QCd9P7ks23f0e0VRrpM=;
 b=ru2SwA4OqMealPMUj0ZIcK3sVU9SHn9dkt55NOkHsGb3cEbhRNsRaz/NhfJFueVawlQ+TOLhP
 l4UJyNsAn0lCRZqaxl7b7mXaPSxkm8Azk+US3LEbXFj5olr9QtJFAlI
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: dickson.wu@certik.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Sudeep Holla <sudeep.holla@kernel.org>

commit 2224b622260ba590ab56ea1585d6bf7610be25b2 upstream.

scmi_protocol_table_register() can leave earlier requests registered when
a later entry in the same ID table fails. Each request retains a pointer
to the driver's ID table, so a failed module load can leave a dangling
pointer after the module storage is released.

Unrequest only the successfully registered prefix, in reverse order,
before returning the failure. Leave the failed entry and the remaining
entries untouched because matching requests can be owned by another
driver.

Fixes: 2858f6e5f064 ("firmware: arm_scmi: Add multiple protocols registration support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://patch.msgid.link/20260722173521.2184378-1-sudeep.holla@kernel.org
Signed-off-by: Sudeep Holla <sudeep.holla@kernel.org>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Tested on v6.1.194: allmodconfig W=1 build of
drivers/firmware/arm_scmi/scmi-module.o, base vs patched, with the
same two existing genksyms warnings and nothing new. Boots under
QEMU/KVM; the guest has no SCMI firmware, so the rollback path itself
is build-only.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 drivers/firmware/arm_scmi/bus.c | 31 ++++++++++++++++++++-----------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/drivers/firmware/arm_scmi/bus.c b/drivers/firmware/arm_scmi/bus.c
index ef70232511873..4c716ef1bd50f 100644
--- a/drivers/firmware/arm_scmi/bus.c
+++ b/drivers/firmware/arm_scmi/bus.c
@@ -134,17 +134,6 @@ static int scmi_protocol_device_request(const struct scmi_device_id *id_table)
 	return ret;
 }
 
-static int scmi_protocol_table_register(const struct scmi_device_id *id_table)
-{
-	int ret = 0;
-	const struct scmi_device_id *entry;
-
-	for (entry = id_table; entry->name && ret == 0; entry++)
-		ret = scmi_protocol_device_request(entry);
-
-	return ret;
-}
-
 /**
  * scmi_protocol_device_unrequest  - Helper to unrequest a device
  *
@@ -190,6 +179,26 @@ static void scmi_protocol_device_unrequest(const struct scmi_device_id *id_table
 	}
 }
 
+static int scmi_protocol_table_register(const struct scmi_device_id *id_table)
+{
+	const struct scmi_device_id *entry;
+	int ret;
+
+	for (entry = id_table; entry->name; entry++) {
+		ret = scmi_protocol_device_request(entry);
+		if (ret)
+			goto err_unrequest;
+	}
+
+	return 0;
+
+err_unrequest:
+	while (entry != id_table)
+		scmi_protocol_device_unrequest(--entry);
+
+	return ret;
+}
+
 static void
 scmi_protocol_table_unregister(const struct scmi_device_id *id_table)
 {

---
base-commit: 4560fa720c48d7341a248bbd0d722db71ba6b421
change-id: 20261212-scmi-61-a8ae5d916d43

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>



