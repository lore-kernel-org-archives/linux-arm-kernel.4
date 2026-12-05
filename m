Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C90606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 00:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UldJ7Yic;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XhVAIxAU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pOAvkalaODeFYxo5bJziBnwx6u4MWHjiSHRqmEwBMpg=; b=UldJ7YicHBE4Kub9UopKOQ2kdz
	ULCZ/cKL5Z9bFYj/wiBgO4ZXpev4tD3uyfVqltUraI8OovFXlDUkn1oMHBeIn7LZbmMRuWtUMkeOM
	yBPHlF9qNoqRNNYHJxtYmfkDbTHyrl4RIGbu2J9jrkFkQ3LM90eMiTVxJZHzMBCmDCmbuZqtnHqAg
	l+AwfAJyoH/opSNAAqXqcH/CxwkGRb0vC3oRkRN/i1GKNFVfHPWZ8uAbYuo5aquBdXAOWXtTKZbOn
	I/lMp/2iXazXgiOuV1v+wnLQOw8lb/T1Vh/DCzJnz2Zy7xDkpIKt5h2rmz5cT0jk8U1ucq4a2qwYj
	R0q6TuuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZdHk-00000001mfY-1nND;
	Sat, 05 Dec 2026 00:05:52 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZdHf-00000001mf7-0a0M;
	Sat, 05 Dec 2026 00:05:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 336BB40BB1;
	Sat,  5 Dec 2026 00:05:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796429146;
	b=ciOoRcRaClzzyYbGz2x2PrYgs4mis10K6PsqLA0OlWty/S0/ihovRsoSzwL1ESwnxKZ/
	 /yRwIz8bEebZGrEjLqH6xVEBdSlmnw1vJwS/wyjOKQ6YJ8YfKEZil3L3K0rVbZWDHKmU1
	 +KQWhwmKLexLHvwvSXNpVK2K+uznHlk9IkB7+ZHrFMSg21nXI67muWuj0Sqkoi5CIMk30
	 qPVQnNW7Omv03SXJfrgVKQM5TQRPzdlmSJJVMkQ4lrfqb4N4UHgLGwL/mes2ku/j/IkRm
	 rHnidDdS3kxt7ndo0R5rguB+CivrnU8/Wf7FoCnpf3+/0xsu3IAiZdBI/4w8EsvnYjQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796429146;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pOAvkalaODeFYxo5bJziBnwx6u4MWHjiSHRqmEwBMpg=;
	b=CCzeXI2L6L1JBXXoyvPuiII+qsqjgBizNkEgn9ZNO+YPGc7Ai1NgotylMcuju2JKJk/g
	 kD7eGKMREb/ZPgO3tyLsq2QzxXEAtKwA9aaEPVC1Q2HL4EMc+VuxL4CW2b/LUIPnyJoRf
	 r8FhnwF7Pw8Ev3hPA8/C54HrBgESfR4mdJNyBMmIfflat1wm9fbBF81apn4gSM0fYcvTh
	 q4P2o9HBZMdBRtXd5qqyZKfCl9CcaZpC21uCLSuqpELEZGYqsoZN4c/TT7cUmhDAEiGfm
	 4f//cKmEtkSm4tm4odmkwH9uIqSzVctNa/pw6lCwcLLuMbOLzBqVa3ALrCTZrp8jbXA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7C8A81F0092B;
	Sat,  5 Dec 2026 00:05:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796429146;
	bh=pOAvkalaODeFYxo5bJziBnwx6u4MWHjiSHRqmEwBMpg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=XhVAIxAUcgnD5x30GvLmh1Fz8oOMKXzZj2hfBoQuKFqp4kh3WNW4sQJcmadiNDziT
	 TtIllsLQGA4A9wYMZ9K17re/1MwJUolVhycTuouSSlLHy3BCEyGtFUOmKlsKn+veLr
	 buYp8Kqh8ldB+1iL76/y/5oZyRaO64dxR/4ZK3/6NZO0cNy74vggBmGW+9/37Ksd/8
	 V9kSUq1r1oWTbxxqSklRQs2So7fVN/o4TWokVERuyXWruPSOtOp9wERuHwIhkPhbON
	 7JsdcqmkrGQTgbUQmETn9TvZ3uycYN1mN80lqRJlXcJjji3m9uvdricHpi1pQmR3QR
	 3IQysFalJcdEQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0E1CA500C9;
	Sat,  5 Dec 2026 00:05:45 +0000 (UTC)
From: Felix Huang via B4 Relay <devnull+akafelixab.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 19:07:22 -0500
Subject: [PATCH] platform/raspberrypi: Pass NULL as the unused vc-sm-cma
 result pointer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-raspberrypi-vc-sm-null-result-v1-1-a25cc4451bcd@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSw6CMBAA0KuQWTsJbaB+rmJcQBl0TK3NDCUaw
 t0tuHybt4CSMClcqgWEZlZ+xwJzqMA/ungn5KEYbG2dsXWD0mnqSeSbGGeP+sKYQ0AhzWHCtm1
 ObjieR+M8lCMJjfzZ/+vtb839k/y0pbCuP+RgveWBAAAA
X-Change-ID: 20261204-raspberrypi-vc-sm-null-result-55486d79f16c
To: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, kernel test robot <lkp@intel.com>, 
 Felix Huang <akafelixab@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796429242; l=1282;
 i=akafelixab@gmail.com; s=20261128; h=from:subject:message-id;
 bh=U05C8R5otJRhioO+sTHmUtF3Q+3PQTR5L4nh85a7zKY=;
 b=Fl1L6kcIuCavPa8nhbBykOa34wM/cwa5CJPLTMze0IHY8R+btSGCF+9x+37x6mZBCfOc8ndJ4
 iTtFMWwoUvMBa9b93Nbco44Bj0kBYqfkrtz5V4qnzH8LMz7h1/Jbwo9
X-Developer-Key: i=akafelixab@gmail.com; a=ed25519;
 pk=Axl3BM1UWa+m0/AWcEhRIdIk/WY9FnY4wZkyQn64uVY=
X-Endpoint-Received: by B4 Relay for akafelixab@gmail.com/20261128 with
 auth_id=1670
X-Original-From: Felix Huang <akafelixab@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: akafelixab@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Felix Huang <akafelixab@gmail.com>

The VC_MEM_REQUEST_REPLY call does not provide a result buffer.
Pass NULL rather than an integer zero for the result pointer to
silence the sparse "Using plain integer as NULL pointer" warning.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/r/20261202053807.uwQze16e-lkp@intel.com/

Signed-off-by: Felix Huang <akafelixab@gmail.com>
---
 drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c b/drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c
index 54d3187355..77a9b81de8 100644
--- a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c
+++ b/drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c
@@ -508,6 +508,6 @@ int vc_sm_vchi_client_vc_mem_req_reply(struct sm_instance *handle,
 {
 	return vc_sm_cma_vchi_send_msg(handle,
 				       VC_SM_MSG_TYPE_VC_MEM_REQUEST_REPLY,
-				       msg, sizeof(*msg), 0, 0, cur_trans_id,
+				       msg, sizeof(*msg), NULL, 0, cur_trans_id,
 				       0);
 }

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261204-raspberrypi-vc-sm-null-result-55486d79f16c

Best regards,
--  
Felix Huang <akafelixab@gmail.com>



