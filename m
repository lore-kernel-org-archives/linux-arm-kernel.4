Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7230606A321
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 17:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xlrz++PC;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=FL+Y3Iov;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=IkmjUp0d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=IgpWRwe424FPAPWLat0bE0yKt+91UGXIhDS5JQD+I4s=; b=xlrz++PCxjBEpysydaGZj58ymA
	lfFlyVyfx2OvoH/0mUdMjR3ujkr8hXmOjWkXfRU2xn2R8FRD1qPUsgGYqMbcYIShGLKFs8IVmxFct
	dZPbJ+75ZEg8Hu4O0/DDhLT4f7EDzXrZJIqTgpPMjjWciKWz0WGH570xNKNYXnI6G4L1dOVyxqJ/b
	nBrarBHkPrBCV/IG8WCbMYQ4GSE3KYB2iCzjkHX3d33SHQ5MMLK+5FeU84S/HjOXJR3P/xns1QCmD
	6QADqH7IoLoO4zWHsqSkgfmq/yPFw0oat4DoOsasUrL3yCNlkPeQqDXMvqxCr5bwXme0z/naS6AHE
	GcIirFyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWhk-0000000BL3n-32F1;
	Tue, 15 Dec 2026 17:52:48 +0000
Received: from fhigh-a3-smtp.messagingengine.com ([103.168.172.154])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWhh-0000000BL3J-28RU
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 17:52:47 +0000
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 8C83F1400167
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 12:52:41 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Tue, 15 Dec 2026 12:52:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1797357161; x=1797443561; bh=IgpWRwe424FPAPWLat0bE
	0yKt+91UGXIhDS5JQD+I4s=; b=FL+Y3IovwLVlsgZXLeQy2gN9AtqpAt+U4Wh3c
	TqVD+sU6cp4L//6+fvpn8WonVxt58ter7RO5B7btL3kfsYCI3Xdh7mv7gxB2pjOo
	CV2LC0g/DRWc8tWYkX51tt6WcYeR9wYi1gzRTI+WNS/n/keA/eHHAioYGKm/G8zt
	dn6vOhcaJ0o2x0RST5yQqCOfMik11UbXVOxWA2FkjxWURSJ5ZH7JVCazwvBIGI6G
	RfMbJYz7ZC4ieFWn5Rus3FjsZ5GbzPX5SpjDAHJw7VdWakOwhessz2spSoA8eVYH
	m1PZYyTOmH2onsmF1PnEZD96s6uI7DxySfkB0ObfOaumFTUVg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797357161; x=1797443561; bh=IgpWRwe424FPAPWLat0bE0yKt+91UGXIhDS
	5JQD+I4s=; b=IkmjUp0dDOcFjqk7rw52xgR+L8VXqMlw7XYl/UZkK5lZYQ3mv4l
	QkrY6b2Zp51UH/D6/ez/Zj56X9BDn27ecLt/WKVaC88mjcVctAC6mXyWWCemr5jd
	LdRO2jEQAtxhQ4yJEgT6nRZ3bI8oFjbTQ9t0tbFN88xN+9S3feiskNqL7VvjSCWJ
	16IfETGwaOPnO9LI3tzNhjIOYU+VgB4WtCxSymE+LYpYZ1yGMQsv5L9p7tBdgVt8
	y7Fpz8XvrXyjiSIS4BUKwDhNG1FPPdkwku4FnKBZnwWym6dPdvfYjlSlakkugRt9
	aWDuDEA5Joz22kzfdzIGX80OKs7HpPnNsAw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797357161; d=fastmail.com;
	mf=PGJhcmFudEBmYXN0bWFpbC5jb20+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm1:rsa-sha256:iFFKJtyuswcFTh4QYRjnuEerERRuYV6ZypSjGU/fZ2jDvGX
	G14MrFni3Keub3B+aAHlL0v32cZFyUK4NgKHzKHqwNpUvs5If771ODd8PMHGiW+q
	hQ+yQb5cDBXDBONxUHbRfx4uvCP6BXAfOKufozR04wcK+gJUSBwFtoGEKlZgBlQc
	/KEYxdOZqlTrInF+wHke3YP12BdSpEF5XzGWUsyimAhyuYEJDMEh5rD22b2JM4u+
	Dr17SWVggeLhuihhyECo2pZVKsk8FcPSI0EJq2qcR2HSdrNXAmHdYJd2F6KlTAth
	PMCK2lcx8NhfoET6tvoMgksUDjLpkAEdepSVzHw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:xJVc9UFkbmwhmEyjM5Iv5Rwsmu9oI1M52P7iS3Zl3xE=:fv9Kyhdere0sg9U7Bk4TF7SkFvd2mYeDzRtGz3mHkxU=;
X-ME-Sender: <xms:aH4ha_p_TMYRFXlTprZYf2pMu3wVPaQb9yod5_J7wHmU89mhYNEguA>
    <xme:aH4haxzrAxv63ZuH5ZVeZiUAyRdpKI-khvNviMasDqjwyBO2Wnh8-jAs00EryAKUX
    MI46XN-fI5xhOfDu7xfQgPoVZV2BuLwn6WG7izqr-KWbCkQ-6kl2wrm>
X-ME-Received: <xmr:aH4ha7tQT9VdOWr3tP3qcjBm4yAM6R6Uc6qHYYcVg4g3QeimiekPz5c>
X-ME-Proxy-Cause: dmFkZTE9kGT8uMhE5edi87s44aZePFqhIt0R3RsAF+Wiv++Qevka/ylyiSeH2ctsMq9rKt
    tCdDp2l8yrwHY5yVkjf589IpgEg29YR4krctGOLH4c9mh6sX3s+hN+lcJB6KAGXHJyy47/
    TDPYtIJNEj692UcGQuSFxF6baiDAVyUZbhGnWN+DPyuRmxUM/mMrNa0VysY35aQoYS1EPg
    YeQmxvhXQUF2Qk2Kg0rocn3/P+Y4/8Osdnk/tZOhQokXtNizffq2SnOHVhr+wcpwhW5H51
    DAW4uQec9fF2FuijPr1k4fTNmHIrlnVcgqTAb3W47Vsk2UnAOlC45wNaKlQ+CLyK9Qs2W2
    5yvCHd2/lsIu0nJ7f+H9eEdl6ON+n8oMQhVnlfHAJTELGTP0wxSj+vJJutZ0FICUlvD0Q+
    VSnNkRkqq4WH1KqJBiu3j0cZJ+oSBGBhR73cqXjCbNekUVg4gulN3/WzRYQvhx+0GQJfaJ
    7TVdEJ4IumzJ0t8lVdSl/LM25YrxDcatJP1XifRkAxAQIRrBhFyEdwnxJKwsHunB/RIPtJ
    n2Ep405lO99oo+p4yhNw44HwxYuCjZ+IJqRDh4spDsGMiNbjY/55fk9HbbENHxY4lZmesO
    f9vaELUBoyxmEwlRET3w2B5PFlKP1wbbQ+sosel5ZkqJOB8YPBB2c35B0K6Q
X-ME-Proxy: <xmx:aH4hay3gG_4H7Ik2uWElpcvH37d8JF3nOT-Tc4__YA9ATCoOX41tag>
    <xmx:aH4ha7ACs2lz69XK1c6D5I4I-TGaU2-kBDH86VU6zQ8T6FT_gE0kEw>
    <xmx:aH4ha4DkT1XdRPn4xyEdvWfhzo_xB1f3GpN7DRXBEBN2IcquJfYQ8A>
    <xmx:aH4ha0lVOVn3wU06zZHiLhGAV6xzjcGmtV0GbBAjE-Uld-FQQMkgmA>
    <xmx:aX4ha12XK5W48yHwncNJthLxbgEBYlarCmXgsbSBZ561R6FZkXlBv549>
Feedback-ID: i9dce4b48:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 12:52:38 -0500 (EST)
From: Baran Tuna <barant@fastmail.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev
Subject: [PATCH] KVM: arm64: Use %pe to log PMU event creation failures
Date: Tue, 15 Dec 2026 20:52:33 +0300
Message-ID: <5a7b28235f9cf774bad4833ece568890a6669518.1797357043.git.barant@fastmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_095245_940626_3A7B779B 
X-CRM114-Status: UNSURE (   9.61  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When perf_event_create_kernel_counter() fails, KVM logs the numeric
errno extracted from the error pointer. Use %pe and pass the error
pointer directly so the log shows a symbolic errno such as -ENOMEM
when available.

Found by Coccinelle using scripts/coccinelle/misc/ptr_err_to_pe.cocci

Signed-off-by: Baran Tuna <barant@fastmail.com>
---
 arch/arm64/kvm/pmu-emul.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/pmu-emul.c b/arch/arm64/kvm/pmu-emul.c
index 388a6244e7b2..57ed8d7be5cc 100644
--- a/arch/arm64/kvm/pmu-emul.c
+++ b/arch/arm64/kvm/pmu-emul.c
@@ -744,8 +744,7 @@ static void kvm_pmu_create_perf_event(struct kvm_pmc *pmc)
 						 kvm_pmu_perf_overflow, pmc);
 
 	if (IS_ERR(event)) {
-		pr_err_once("kvm: pmu event creation failed %ld\n",
-			    PTR_ERR(event));
+		pr_err_once("kvm: pmu event creation failed %pe\n", event);
 		return;
 	}
 

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.56.1


