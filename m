Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 181CE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 16:15:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p+TXRTgB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UYEUoBe0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Q+aTIjS3XczuxyPgPP2g3ohurJp/Xzmvd/3S3abyyF8=; b=p+TXRTgB27dE3flcB5dlBl2fDK
	Bq5H9f9VR+frtpcSvKhKE6Lk7q4ltWlsZJgwaL4z1aJpAen6AlZh6aCyPzqi9PiM1xPvSYexrGu7X
	yAxsgtO3nwqqsYAY72tUxuf4iTPO6IjUruT/+GwLmd3WpYtYompPs1pERGq9Z8Vxzl4G3CbOM2n1A
	f7KMgrfcp/enijBDb2YRTIMYu0jSH/wtt+H+2qZXu9b2a66CoPePB0y6pMgThes3fhbT8lG6pFvmV
	eq6lheycGC9a2xozrCit8JIY8Z2P4VeBtbBiT9a36Zp6qRpo3a96gp03vR3GUsP6v5TUXvR2M1/O8
	D1927dCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcPl6-00000003JMB-36nS;
	Sat, 12 Dec 2026 16:15:40 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcPl5-00000003JM5-1wgt
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 16:15:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9B9F8600CE;
	Sat, 12 Dec 2026 16:15:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797092138;
	b=GHzI+va31O/E7FusIjTHl7rtOyJtROIVrQ0/voAetMzkL36prprq1Yi51L8VW4KvDlvw
	 q5QIz1NkleEcNuylytqfIdK83jO0i2URY8I/AXmYo2FwbboNOJUB5707yvUa1c7Kmxv+r
	 Fsx8ta+FafAIa9TwvGBC7lKc35MXm7nGBqPhb6SuhugdilwMd+6S4yzfTcp7obPM8XP+m
	 zS6/GfFfS7PeRvfjCAX5pwxCjknkvy9ePXMVH0TrHoNkhA8E8vAvSxW32dX0HJfoaHBI4
	 CwGlJ3RygpTLsQM+l3Imkw02NCZ4g4/RhIZJvYU70udh4OpZxXNUFIeSxHz9kzW16GQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797092138;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Q+aTIjS3XczuxyPgPP2g3ohurJp/Xzmvd/3S3abyyF8=;
	b=uqosi+NG51VoiFHMDHz/jKMYS5S02XXjPIx0ESpH71ZefvoW24IfO6+bl4GnPU+K2k7R
	 uELkswEpZcbgc2YPACNx9afYMwA17eKB6RhIEVgSMs+n4mUnDO0IvRcgWRm7gPHZyA629
	 yN/3dQ4cC98+9ZlLCtBGfXM80KLm9F6hs+HduQwbITMpp6is5cUF5NN1DUYcFFZcBhdMo
	 hPKQRh5Xxen9VjSSNSfXLFueZtPY0ddAjhFPxHXepcX6jhc/xMjCLIFlwSTFsjVNfGj5o
	 VbfAKgFVE7TQVBUInB+Wyx3lndgVSpSGABmP41Wt8qDq2vHf6Kq89CO09UZh+LWoAHQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D96271F00936;
	Sat, 12 Dec 2026 16:15:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797092138;
	bh=Q+aTIjS3XczuxyPgPP2g3ohurJp/Xzmvd/3S3abyyF8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=UYEUoBe0pypViMyXVYACeIe0WGNMBQCHmCEdIAn5jFDOkR8NPWbHzWFLk5vXwbbZP
	 beXV21dPPQUmj04pp7eAy0bRhG4i0E/9G+z0N221Hk25svx75uvSGXGvgmcjQHF6rl
	 jOeE/wdxOWhTqY0RV71fMf+H/XBVpjvER8XMVQ81R8j0Qo7RBxdTIzL6g7ud6431rv
	 AQnW6F7d92XUo0DU8RKecOXtCxrZ8AALkEsa6kEmfVCgc1mvi2OPh9l2AEXqM1lo1u
	 MQ45auXfAHJmOnQfqvX0NUpi3lUQHNj+ax8OeNQ5FuRw02iYRqDxuKQWbBTWPqx6tf
	 gxoChZy53KKxw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 69A2D52F78;
	Sat, 12 Dec 2026 16:15:37 +0000 (UTC)
From: Kaan ILGIN via B4 Relay <devnull+kaanbusiness03.protonmail.com@kernel.org>
Date: Sat, 12 Dec 2026 19:15:30 +0300
Subject: [PATCH] ARM: xen: update devicetree binding reference to xen.yaml
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-fix-arm-xen-doc-ref-v1-1-9fc44ca5c012@protonmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MywqAIBAAfyX23IJu0utXooPZVnvIQiEE6d+Tj
 jMwkyFyEI4wVhkCPxLl8gV0XYE7rN8ZZS0MpKjVpAk3SWjDiYk9rpfDwBs2hrgfnFHdoqGUd5G
 S/us0v+8H67M7GWUAAAA=
X-Change-ID: 20261212-fix-arm-xen-doc-ref-342e89c407b1
To: Stefano Stabellini <sstabellini@kernel.org>, 
 Russell King <linux@armlinux.org.uk>, "Rob Herring (Arm)" <robh@kernel.org>, 
 Tejas Mutalikdesai <tejasmutalikdesai@gmail.com>
Cc: xen-devel@lists.xenproject.org, linux-arm-kernel@lists.infradead.org, 
 Kaan ILGIN <kaanbusiness03@protonmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797092137; l=1220;
 i=kaanbusiness03@protonmail.com; s=20261212; h=from:subject:message-id;
 bh=AZGly1YlBTLWPZzLhtOjHsk0+y9dK8GYNrC3Ft5u/ec=;
 b=7wXelexbsPbEYh0rxU537YEFzL5f7J7CSVFqxByYGRwHR2XZkvwSLuKwwcjZoDoA0PO5kA9xI
 snRx4h3YByvCqP2JanNQe+dlcitJuWsEKH1s/cDl5BjCz8CpPmx2SFn
X-Developer-Key: i=kaanbusiness03@protonmail.com; a=ed25519;
 pk=NHMGNZtXSnIQvzAIImDOo6XPrVDzVfPJzAEqTXSSEt8=
X-Endpoint-Received: by B4 Relay for kaanbusiness03@protonmail.com/20261212
 with auth_id=1856
X-Original-From: Kaan ILGIN <kaanbusiness03@protonmail.com>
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
Reply-To: kaanbusiness03@protonmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kaan ILGIN <kaanbusiness03@protonmail.com>

Commit 4dbfe5467485 ("dt-bindings: arm: xen: Convert to DT schema")
converted Documentation/devicetree/bindings/arm/xen.txt to xen.yaml,
leaving a stale comment reference in arch/arm/xen/enlighten.c.

Update the comment to point to xen.yaml, fixing the warning reported
by tools/docs/documentation-file-ref-check.

Fixes: 4dbfe5467485 ("dt-bindings: arm: xen: Convert to DT schema")
Signed-off-by: Kaan ILGIN <kaanbusiness03@protonmail.com>
---
 arch/arm/xen/enlighten.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/xen/enlighten.c b/arch/arm/xen/enlighten.c
index 25a0ce3b4584..0b7b7e3417e3 100644
--- a/arch/arm/xen/enlighten.c
+++ b/arch/arm/xen/enlighten.c
@@ -251,7 +251,7 @@ static int __init fdt_find_hyper_node(unsigned long node, const char *uname,
 }
 
 /*
- * see Documentation/devicetree/bindings/arm/xen.txt for the
+ * see Documentation/devicetree/bindings/arm/xen.yaml for the
  * documentation of the Xen Device Tree format.
  */
 void __init xen_early_init(void)

---
base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
change-id: 20261212-fix-arm-xen-doc-ref-342e89c407b1

Best regards,
-- 
Kaan ILGIN <kaanbusiness03@protonmail.com>



