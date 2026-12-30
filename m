Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECBFA606A684
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 05:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YakTauFf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0HQfacsV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=n2IH9mge8Ey+MKBvsqtoN5QPzeABRmiA12xq0RnHxA8=; b=YakTauFfiLteqnz3AlEvlFSIGK
	WuIb64dFkDmPjCzOS+XZ1zbFZMFA/SOqje8Jd7jhE8vqCsw0NyPzxDXjsrq5L8wbMZtMl/3ugHK9L
	B+1YeblQ5ewvNPpg3qfoeJAaSTegzgZoA2N3fNmYFD7AT/7FbZ9YwrzTPf2GMl/xAEHSoen9WAQOH
	JALsL9F0x1tQQ0XOxWJjPkH4PnASXV5ypMO6dTTphul5JogwxHbatS89vB0t1eax6EmDfdKDuxCkm
	SFLqWVrR5IE+m9GJkCPtEm9ESww64wah5agOIY+MVPt6in+OKvP0eI5EiATDku2Az9yG5brEWYaHt
	RfYeqHxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xim9O-000000054C1-41P4;
	Wed, 30 Dec 2026 05:23:02 +0000
Received: from mail-ot1-x333.google.com ([2607:f8b0:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xim9M-000000054B5-13nz
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 05:23:01 +0000
Received: by mail-ot1-x333.google.com with SMTP id 46e09a7af769-86649c36fa0so6145207a34.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 21:22:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798608179; x=1799212979; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n2IH9mge8Ey+MKBvsqtoN5QPzeABRmiA12xq0RnHxA8=;
        b=0HQfacsVravC2qKwFzSN7AAWP6VAj3BOb2u4+kuVpZxE7hcQPv5olFzk+dyw5QvgXj
         HzAdiwRHZZg9ti2w/LWCWi1tsoLg/xgdBxVQ3FMKXvH5kvj/sDQE20lORHOM3SrdwBWX
         BS8O6bX3lUuDL48vTpUYhUIulXyT2qySpTwRSO3pym2/1WH720DI8Bim7Bfq4Sk34a2z
         fR8hERGdQxe7jK1FVd1ZyW9w5CqwJNl0G4su0ETfYn+dCb57mW98ZC7VcQiuJsfA5DHS
         ajmXL81EM/pQHhyHxGQO3M7hG6iP869BbTIRdWC2YSa/Uch083FOddE+vjF+B7+I5HYr
         No/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798608179; x=1799212979;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n2IH9mge8Ey+MKBvsqtoN5QPzeABRmiA12xq0RnHxA8=;
        b=TjGA1dpJvxNSbp1Hov/0RVH1alzOwHNw8kSMnvJp9cndgyg0gsIPBQCYDBX0mzIhYk
         ZY/Usuv1otc+inXMvfC1hwVEIpJxZ9tdIyFf5Ved/Q3AtIdJuucA80OgCBz1DOdhE0k6
         XGkAy/REvje7kSNgowtYEA5ePygGJjM4VhsK567nvgqsyt96ql29CKy0DObp+zTYGP+7
         x6WBQrvsCZFImQw6x0Uu9DdprlP4Vyu3jUWCCwZsmu0V0qMcfl6v0/KawsC74g3igwcW
         C/xu1iZQiXztEDAXYRDcHoyZqKi24rcgwGaQTbx1CfLnN/jOO2LU1b+ABzXNg7OzYjo6
         Tdrg==
X-Forwarded-Encrypted: i=1; AL+hErEUdA0YyeobYwAF/pVU7+iKf4AeuIVB5mC0dGviPLO8AanA8VS5ud3HyXwL2wvtpMMm3CiEtAvTY/g9jBOd1HBT@lists.infradead.org
X-Gm-Message-State: AB4q+uEaPkfhqLiStLqb4aFy1lhnTe+bDJ+Ffgf927bRI8wqwFqSIcQh
	60zIw0AevkwiIEKEyOsjVhNz0McmyHgqCtAEIR9Uy42koRj5aH2KDPfD
X-Gm-Gg: AZFdTZdDG/12Pzw37efeNU/DCMUpVTBeHi6fgVH1U2jFmIEyogtsoowlpSqeBChROuZ
	2fe2z/xlADlBjCSVDV+tHnKSfj47nkxTGx7C0svOnoX3fSJMqw8t/UAZ3FAkELTRmXd7a5TU38d
	iPUyzQZ4u+lenvW5xebcu4YtsN3ZODYqu2PpT8HVd/tcojPb/KsyZB4dag11v3cAfD0wHk8R9Jd
	nOJ0EmyHI3St+FBUPJfp97Z7gkH+N4n8khLecPGB/QHMt/4RZIPyyqX1r89lZQUczAlUlc+vz5e
	5qwgp6k4UlxamgUiyUQQ8X6LxT8eHGh1+adiypoNJ3SNB0BuCrpWaftj8er3/xlgjs33kNt5glC
	O/7gvejnO1zpPfamV3B5LU2t6qZ6oG829r+4ElVXggsfCYJRupVtwJeiTSraM9wuL2P4FvbbRzz
	W30gUtcaPE9AZyQW60NLFUe5mP6RJXN2eAU4uQ4ek5/o5snnVlvEQOpSMhKgZjyuG/s0vUuuz3z
	qdApDQnTm9iFjIEOJaS+LX418f8klWq0R+UjOKfj4X/hescSTehKM7qt2GSlEGKV4NpPCyBcwg7
	pn/OWEnep2WNmX6Xf18v88K7uSbVaQOlumorsms7WoFgzTfw637qP/Z4beJk8SbKIa8+96eMUpn
	TPHCgH1I4lvG2tRQkA2qMoFlYLrcQOrOgJSGLx649qRaEjTQ4PBkUoWnsR8+6oG8LK9WSuqJyd9
	AAQurA4FYj1hDE
X-Received: by 2002:a05:6830:6414:b0:866:78a9:d719 with SMTP id 46e09a7af769-8668404d7f2mr15762582a34.13.1798608179104;
        Tue, 29 Dec 2026 21:22:59 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866540e8e91sm31176686a34.23.2026.12.29.21.22.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:22:58 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Alain Volmat <alain.volmat@foss.st.com>,
	"Lad, Prabhakar" <prabhakar.csengg@gmail.com>,
	Sean Young <sean@mess.org>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-media@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 0/4] media: Disable runtime PM when probing fails
Date: Wed, 30 Dec 2026 05:22:43 +0000
Message-ID: <20261230052254.667640-6-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_212300_297846_EBE2F273 
X-CRM114-Status: GOOD (  10.46  )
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Four media drivers enable runtime PM and return from probe() without
disabling it when a later step fails. The next probe then prints
"Unbalanced pm_runtime_enable!".

The patches do not depend on each other.

An LLM helped write and run the reproduction tests.

All patches were tested on next-20261221 with KASAN, on the QEMU arm
"virt" machine with test-only device tree nodes, fake registers and
test-only kprobes that make the later step fail. Before, runtime PM is
still enabled after the failed probe and the next bind prints
"Unbalanced pm_runtime_enable!". With the patches it is disabled and the
next bind is clean. Nothing was tested on real hardware.

Yuho Choi (4):
  media: i2c: ov64a40: Disable runtime PM on probe errors
  media: stm32: csi: disable runtime PM when registration fails
  media: am437x-vpfe: Disable runtime PM on probe errors
  media: gpio-ir-recv: Disable runtime PM when the IRQ request fails

 drivers/media/i2c/ov64a40.c                    |  5 ++++-
 drivers/media/platform/st/stm32/stm32-csi.c    |  4 +++-
 drivers/media/platform/ti/am437x/am437x-vpfe.c |  8 +++++---
 drivers/media/rc/gpio-ir-recv.c                | 10 +++++++---
 4 files changed, 19 insertions(+), 8 deletions(-)


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.56.1


