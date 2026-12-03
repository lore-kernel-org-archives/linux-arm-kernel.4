Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27925606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 11:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nHX1Mg85;
	dkim=pass (2048-bit key, unprotected) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=PI+2gOVT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=W7MULu6ePyWXN0qvFgQQbmN/lfRnEbjY5rDLeoX/TGY=; b=nHX1Mg85ayNENfal4IWQ9mecC3
	BE2ugb/4nMh53l+9m1PY421rWnPemQTV82OTu42wG8UDA3WGP5IeR7McFVGETmq+c5kXJxHBCrzJC
	ddllDwdqGPHfl9SD1vd59s872ZIHzF2liAwhh57vmY3frvTtQidK7P0JrB3S1yd4mcIuMQ9XugXqy
	4/yQm0rxzCxLElbDD2pvwPLWSrI/fFII7pX0k7VQk50Kc+P81DuS57bHYIwwI+mw54OL8ouSV2DDa
	2jlIiwM6E7it4p5iaUzUZq1jRVnNvXhfr040j8HAzl/AnGNThX4Ipv2lHl1s9dzahZUkLH5B0zUW1
	ujQ+eOkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4x4-0000000ENpV-0sX2;
	Thu, 03 Dec 2026 11:26:14 +0000
Received: from esa10.hc1455-7.c3s2.iphmx.com ([139.138.36.225])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4ww-0000000ENo6-0B6x
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 11:26:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1796297174; x=1827833174;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:to:cc;
  bh=GGj+nL2P9zXXc4+61v7bZkVpq4DHRfPnLMJL1aDHAvE=;
  b=PI+2gOVTpa/3aNw++JDoTZ5F9pHPVEiri6U6J0GLQntulSPvBQSabg4A
   2wAz1l7tvI3b5v1RtRhP4Rq+fh4zkp98xZFR5aFxORVkXFfvTcWlWGicZ
   xHSI7waz10LdEb5jq3PFFqLUDIXgS9+CC9aKA49J0mh4LiO9LtLUH1xFF
   1mw8BOJ3JAazgsiA5MPqYpK6LVvDwpKhYDr6LU2OVmwwknzURfSnsoSsJ
   zzDyaaZRIM31lfk2qT6nG9vL4LC6y7pT9UhytPCjp7Frhccw03uBXDRiV
   fsTsw7veT1K2X025G8VYiOSi6DIUsgH6jbooOhxWeQ8EC0rKG2e6gQ3JJ
   Q==;
X-CSE-ConnectionGUID: 6Px0SD/WQrGSLWTNMUJ/VA==
X-CSE-MsgGUID: xRL4vf5GRPOG6ZpbAg+ZvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="250316028"
X-IronPort-AV: E=Sophos;i="6.27,248,1786978800"; 
   d="scan'208";a="250316028"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa10.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 20:26:10 +0900
Received: from az2uksmgm1.o.css.fujitsu.com (unknown [10.151.22.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id C7829821105
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 11:26:01 +0000 (UTC)
Received: from az2uksmom3.o.css.fujitsu.com (unknown [10.151.22.205])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm1.o.css.fujitsu.com (Postfix) with ESMTPS id 885088D65E6
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 11:26:01 +0000 (UTC)
Received: from [127.0.1.1] (unknown [10.124.178.20])
	by az2uksmom3.o.css.fujitsu.com (Postfix) with ESMTP id 4BED21001773;
	Thu,  3 Dec 2026 11:25:59 +0000 (UTC)
From: Kohei Enju <enju.kohei@fujitsu.com>
Date: Thu, 03 Dec 2026 20:25:41 +0900
Subject: [PATCH] arm64: mm: Display faulting address for EL1 SEA
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-sea-print-far-v1-1-cbf7aa007d36@fujitsu.com>
X-B4-Tracking: v=1; b=H4sIALRREWsC/yXMMQ6CQBBG4auQqZ2EXYTCqxiLYfnRoVjJDBISw
 t1dtPyK93ZymMLpVu1kWNX1nQvCpaL0kvwE61BMsY5dCE3NDuHZNC88inFIuIq0EU0bqTSzYdT
 t97s//vZPPyEt54SO4wspYnVDcQAAAA==
X-Change-ID: 20261130-sea-print-far-1ce4aa52e352
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, 
 Kohei Enju <enju.kohei@fujitsu.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_032606_472514_E6DACFBD 
X-CRM114-Status: GOOD (  11.05  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 1049c3087170 ("arm64: Pass user fault info to arm64_notify_die
instead of printing it") moved user fault reporting into
arm64_notify_die() and removed the address log from do_sea(). As a
result, the Oops for an SEA taken at EL1 no longer reports the faulting
virtual address.

Log the faulting virtual address for EL1 SEA when ESR.FnV is clear.

Fixes: 1049c3087170 ("arm64: Pass user fault info to arm64_notify_die instead of printing it")
Signed-off-by: Kohei Enju <enju.kohei@fujitsu.com>
---
 arch/arm64/mm/fault.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/mm/fault.c b/arch/arm64/mm/fault.c
index b22736853fcd..fb057f88b26e 100644
--- a/arch/arm64/mm/fault.c
+++ b/arch/arm64/mm/fault.c
@@ -898,6 +898,10 @@ static int do_sea(unsigned long far, unsigned long esr, struct pt_regs *regs)
 		 * so that userspace doesn't see them.
 		 */
 		siaddr  = untagged_addr(far);
+
+		if (!user_mode(regs))
+			pr_alert("SEA at virtual address %016lx\n",
+				 __untagged_addr(far));
 	}
 	add_taint(TAINT_MACHINE_CHECK, LOCKDEP_STILL_OK);
 	arm64_notify_die(inf->name, regs, inf->sig, inf->code, siaddr, esr);

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261130-sea-print-far-1ce4aa52e352

Best regards,
--  
Kohei Enju <enju.kohei@fujitsu.com>


