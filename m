Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06178606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 03:06:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O8bXtxeq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=SRy94D2h;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bfXatVCn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=t18Xy7TSflpLI/N96vfnn3Y4XP9zcL5ItYUlYfQeug0=; b=O8bXtxeqtEJ03tp8FORZTfEqFs
	/1gZE56UCnLlRiAuhYd4OAMUfurcnSTVHKLYoR6+rebPJaZQgzgPEiBeVKE5HU8+roMbq0HDK7MkO
	tVQeMP2JAIZn+FZR9HyNVtYjYIo0MMzyeUU4GePYnP/J4MjKmx33z3Z5eids5T3i8w3KwM+O8y8Zx
	17+lBDFYlDDTd57DdT5yAeRE+JFyU4MBB0l2K+AufXZF0G9/FoYF5UchmYiWswlyW8xaRTFMu8bK6
	aHncwlLagSrPEhiFwJoekaqjyCgB0vYSxqO+f0kwsDj4MBytZH+RUblDMW8kozQXkaiISsPEm3n1q
	3auF/hhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe1pE-0000000Fbjo-0Bzm;
	Thu, 17 Dec 2026 03:06:36 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe1pC-0000000Fbje-1KQa
	for linux-arm-kernel@bombadil.infradead.org;
	Thu, 17 Dec 2026 03:06:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=t18Xy7TSflpLI/N96vfnn3Y4XP9zcL5ItYUlYfQeug0=; b=SRy94D2hDoShlxP1ChdjkgLTD8
	5FaBPfNsTA8yHPcV/DYNSvbz3+AfWRzHIvQOW2g2blgWIO/lx1bK2EwY9oEkCNqGaRUO/fSf1qMRz
	vcAIskj7vEgd1eTjVmImg4I+B/UwxNiIv4WD8IqIRYxkCRfXWH6Kxb9iS3omm3opy1fRbdyvuEz1L
	VHE8NdF8E4uNAgPc0VSLe/q711Pt1gCC/rXxpIV4s6q0bQOuPdKbxOe1BbSvCVvJkoIEODOPv2Y/B
	QHkd6lmNOXY30hVbNpWvRGPZoKdfX/eBgwPvFtN6d76aEN+dJ8JGZ9d/RzD1Nj70L14Ux2peS9S8S
	HGFqOWtw==;
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe1ot-00000007CpA-3IIK
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 03:06:30 +0000
Received: by mail-pj1-x102b.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso125644a91.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 19:06:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797476771; x=1798081571; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t18Xy7TSflpLI/N96vfnn3Y4XP9zcL5ItYUlYfQeug0=;
        b=bfXatVCnp1wlRTRXj2Zp4jp/pGc/alDIhpZUM2QCLn2SULjyxK1WsMgUtUHwJwD6TY
         glxxhVC8HKhPB+fXMY5CIbXP8rsR/wBkZTy9KIED6pJKfW4jRquen37RYP9I+gA90Fo8
         CPSuA5Bl83QMFMMeBEpf7B0bK/0Gom11BYX+6jF+YuLSkVoZwHLcSHjFtrJzBNMF1hNS
         fLnOlHNeaICipbeWV4UaeUvhWXSL5oJ/Hup3O2YD6oh8EwBQOYwyxtPKMtWtOiWGBrJZ
         QcQ/4bdQmIerL9xYcOlTb5bxRe5aCAOkqHBUYJL+m/zTMKOyEqLe0GuCynmJCUuai3Fy
         7uOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476771; x=1798081571;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t18Xy7TSflpLI/N96vfnn3Y4XP9zcL5ItYUlYfQeug0=;
        b=rlsM08gbtxDasf9h59oJ3prj3wQRHLSQThyBFyj2yVgYZho7Ni1C/tAeizC04ZQb5Z
         miDvGKaVCiF2U0QshSzZ6Sq6ubHubXosHIOdza3M1cjf4icSATw6DGSiGOpDo29cEgeV
         TEmuvzavKYukWuYhXq4M9XmebE5TrRyEvmcXuvidAN0fWaQYliGXEeFe05oM8Z0V0qXc
         o3rozvcrEbr7cGnqWYegQRZ1JdGo84Y69Zuteco/57c5/1WTltp7hHbVlyhu0BmHb3VA
         HQOK33DES+ce2o8sIEk5KQ3CShBOITyft3Oz/26UqxU9avZNSnchp7iHEZNRxWNzTrZx
         XhpQ==
X-Forwarded-Encrypted: i=1; AL+hErEexXzVL/Kaodz9o7BgxAdHupvSeMgcaW/Ht9u6fUHYEMnXiduHvo6pBuUV/7HqxyxaCeeq6mWGP/vHtmcM710M@lists.infradead.org
X-Gm-Message-State: AB4q+uGpmG1ZbDlUStEF5wrh65KoZ91m9/IWl0n7UNJaB6Ka4nHG+qN4
	CMqphvZN93Y+6gOOmPRrGDF3Kcmem0ScEQLJ+GlRuTkTSubxbRvXSzAD
X-Gm-Gg: AZFdTZfTzPIKUHCMU7E6HyhSxjrTlys0i9bquBy3i6OpUclU+k0gA93v3mJZ4/sY4fa
	Ehbn/6ofgAhieOPDrZQne6uAauKCRvaZXnCcgEjgmESOctLJapVAJNDFcLlECDvi+EO+yXROtXf
	AOBinQQIWM3S9Cpa+tgCQfioPJfjJBEqIRFb1FZnnNfG6fwM2MMD2BmBSVo5eXpS14PvrKmr01v
	xAGRk5YNfIJq2GkuO7lnCIDqlz8+tJFkSMpSOTMdehXdzUh/XTmQzzNNqHUAgBnuldtXg0JabxW
	1WfHEZRf5rJT8VFoo25VodV3XZUv79Ik2BMrOPn2+qyrCgTLBvd4fsCVVVMw5krbApfOWIODC/d
	SIJE55aXM866r93VEyoranxps7436WH1q0rVIMcJZqcUoHGNBaKdYYHsCd3t2cQVZ8QQRfuRgUC
	arqJDWNiqF8xUkkzWE66yS0kOvqkSuplEhzXWLymv2XBKMaxWXrPq8RLAi4cnicM9A4zijvCuy2
	3x37X+uLOAjM/U0HUjvgOox2T842m8UZEjfo5E1MqH24/dNQhpgTpkJPQn6FcfUlqywg87uR13x
	Psf+OuETCyfDL9G2MD+HBo2xLchKVefSZcjhMpRwMoBCoGK+WqwRueWfhrhdsbCwlvBtABA+o+I
	v
X-Received: by 2002:a17:90b:2749:b0:3b0:9976:c1c6 with SMTP id 98e67ed59e1d1-3b970319956mr292272a91.66.1797476770657;
        Wed, 16 Dec 2026 19:06:10 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b61f2sm6655212b3a.40.2026.12.16.19.06.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:06:10 -0800 (PST)
From: "ping.li" <leeonion.muyu@gmail.com>
To: Ben Horgan <ben.horgan@arm.com>,
	James Morse <james.morse@arm.com>
Cc: Ping Li <leeonion.muyu@gmail.com>,
	linux-arm-kernel@lists.infradead.org
Subject: arm_mpam: boot-CPU-accessible MSCs are not restored across suspend/resume
Date: Thu, 17 Dec 2026 11:06:05 +0800
Message-Id: <20261217030605.3422133-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_030629_006533_3A4DCCD1 
X-CRM114-Status: GOOD (  14.57  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ping Li <leeonion.muyu@gmail.com>

Hi Ben, Hi James,

Consider an MSC whose accessibility mask covers all CPUs - for
example a memory-side MSC - or a cache MSC in the cluster that
contains the boot CPU. What they have in common is that the
accessibility mask includes the boot CPU; let's assume that is cpu0.

During suspend these MSCs are powered down, but the arm_mpam logic
only invokes the save callback once the last CPU in the MSC's
accessibility goes offline: mpam_cpu_offline() calls
mpam_save_mbwu_state() when the MSC's online_refs reaches zero, and
during suspend cpu0 never goes through the offline callbacks - it
enters PSCI system suspend directly. On the resume side the
reprogramming in mpam_cpu_online() is likewise gated on online_refs
transitioning from zero to one, which - apart from the one-shot
cpuhp setup replay at boot - never happens for these MSCs. The net
result is that after suspend/resume the registers of this class of
MSC are not restored: the bandwidth limits and cache partitioning
silently stop being enforced until schemata is rewritten. The monitor
configuration does get reprogrammed on the next read by the
config-mismatch check, but the counters restart from zero with no
correction, and the per-PARTID allocation configuration has no
equivalent path.

I am not sure whether arm_mpam was originally designed with
suspend/resume in mind. If it was, then the above scenario looks
like a bug to me.

As far as I know, most SoC products power down a large number of
power domains during suspend/resume, including the DDR subsystem and
the CPU clusters, so this is a problem we must solve. The resume
firmware re-initialises the DDR subsystem on these platforms, but
the MPAM window is owned by Linux and the firmware has no knowledge
of the resctrl configuration, so the fix belongs in the driver.

If I provide an implementation for this - the direction I have in
mind is PM hooks on the MSC platform device, reusing
mpam_save_mbwu_state() on suspend and mpam_reprogram_msc() on
resume, with some care not to double-restore MSCs whose CPUs
already went through the cpuhp path - would you be open to such a
series?

Thanks,
Ping

