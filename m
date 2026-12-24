Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D72C606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 09:23:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lmQSolZe;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YEIIc7vy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1L++hJAkrcFzqM1CtM3nqlXyVWqerFdQl77ZtaMnqgk=; b=lmQSolZeXmixIQ
	yw+N3EeKfXNq1ov64NSetzfJVHTwZ8H+4e/3jp9ZVs3B8jWtyeByQ6a4p3/MzfLCjsJsTOcdJVAKU
	q7amzUNmO3AzTne5R9FtJUbNMZYGPirdLQRgPeQIidtadF0Xnb/eDtp7q8h5WM7qAt1NmFI03eWGU
	GmbduGtAUfyhkqMbQIxcVcKn7872B0ZfJNy/vh/GEGBjSOg0YlAurBSY+Nr+xDbik+QZzj7LUUs/B
	5VOA4J3IeaP+wY9s6SJR+FreKcles0eIUjnNcIjiNDzmnP1J7faG1eNPGXDqLU5lyYoq7fgcll2Ix
	6sQFuzs768h+2SNLkG5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf36-0000000Ekje-1Ano;
	Thu, 24 Dec 2026 09:23:48 +0000
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf34-0000000EkjE-2Cd8
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 09:23:47 +0000
Received: by mail-pj1-x102d.google.com with SMTP id 98e67ed59e1d1-3bb73499772so1658135a91.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 01:23:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104225; x=1798709025; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1L++hJAkrcFzqM1CtM3nqlXyVWqerFdQl77ZtaMnqgk=;
        b=YEIIc7vy4Pk9+kKgSSlKxpKgXSLSgMiauPDIArHhDkQYtEk68HnMnjfTISjnHzcF3k
         a+GOvCiNTJbzrvSoHIOnHKnE5WBkGFY/1KTJqgomG8p/jkfDCiWXggLJKl7/hOp54KGt
         pvQx/FWaJ66heDkcx0Vpcczvwdt7eeMjUoaWSs6BOrG+IXkjZv9qPV809CzqPDnMz9vF
         vozv1krTkHgP4CKEPxlAqds3Cpyva+mEkT3RTo50GsiNUfp2DtBrD/4J+xWU/v8/kuqI
         nMssxsSQaRjpi5c03PAUyF6ZOBmYMMlhREdAQjYXpMmJbGf6eQUqwyVPJ/oS/GpHIQB/
         LGZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104225; x=1798709025;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1L++hJAkrcFzqM1CtM3nqlXyVWqerFdQl77ZtaMnqgk=;
        b=ljwXtk9yH73bRFqrMApBuHdj9o/zSxCVlnsXIT54aUq4wI1MEi0McUakZvVomgeQR9
         jtzkiWfscTcstCyTtiPK7TgqJ86RjtkAyULEnow5LmC0qbCO310TPr5qSUMiIzEa1DDs
         aAsj0ilvWyYyhd8Q+HaUYPwuxJODvhAg8yVnAAhy9Gr51Vx2n1Jq4l2quX8/g+hN2vWA
         ODtV/1l6vUUrl4Yyn+XZFsgC49Fqivk3r/uQlZqa3J2F6GHsmBbwEZW0swic7Bvuf0Le
         H0arinDVlbAz5twPaQiqEM798mTJ9OrfZ7J36yEdf8b2dhX45+6umkmtWaYCU8v/2SpZ
         OWJg==
X-Gm-Message-State: AB4q+uHgQtyJwofK+mrnctfXpo6jVVLfg8R/UWkyi5/lOcN5frHPfUeK
	y2bMcJ4mKurcjmZ53YQNOEvtffbW97/cWG1dARFwEywMdqrRxCz0vfRr
X-Gm-Gg: AZFdTZdPmDBmPW7O0Q6udHwdLZV2WOupcaKEFlgXynmHr1lW1nNNaWlVxiiPGqh4apR
	drU1Y6j5VOPwgYLG/gG6EbRJl/yqKG2s7U9U7aH8LiYLTkaPqkbqMx41HKiRBXi0rHJOEFR/juQ
	l100FMLijdIxBjvH4Bdz+IEUAcvaN7jGqlSJrESw5oLA3v19lfN+3sErWL8cbjgmbgRr7iSdCsC
	iWQnj+JljmonRlC64JTKVlvVVMN+e8Ytrru+aSUrcYFDiRqJ5LVuka6YhJqA6CdskyMtP5Ii4+8
	rnnPw+ozGsg5VL5c7yPhEoMSD/hl+9VYn683bHida4lAc46beSX46ORQR1xuw7sdPGErrU7KtcD
	mShMzN9vyM6Ia4FsMpFkqA9mcsFCJtT9vA6WQJ9MA+cS4gevJNXAJXPQ00MySYwxCMZ7c+tyTel
	P1+xqI89QLHyOLgywTbRUTowBmBNZby3p8/VG5pk8VAkpKU2AuJIHM+BJIWUNRbccAoVpKEMEXT
	AVLzAt07M8MWd6IK13f7C/VN4tN6MpK39jhkBu80/oSgWSi++g+4gTHBIJFwI6lHV/uKcU0iZB3
	d4htCfWWdSQGww7o0ePQp/OTJb7HM14lOaL9MjmkP6dqXv87kP5vCc0BScDkgaaakQ+cGN0SePK
	j
X-Received: by 2002:a17:90a:da8f:b0:3bb:7744:67d2 with SMTP id 98e67ed59e1d1-3bbbb7e0de7mr7190103a91.54.1798104225410;
        Thu, 24 Dec 2026 01:23:45 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097ed7sm12701815b3a.7.2026.12.24.01.23.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:23:45 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v3 0/1] arm64: errata: Add Cortex-A720AE 4679312 workaround
Date: Thu, 24 Dec 2026 17:23:39 +0800
Message-Id: <cover.1798094270.git.leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223021822.934843-1-leeonion.muyu@gmail.com>
References: <20261223021822.934843-1-leeonion.muyu@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_012346_563831_6479E7C0 
X-CRM114-Status: UNSURE (   9.42  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

v1 is available at:
https://lore.kernel.org/linux-arm-kernel/20261223021822.934843-1-leeonion.muyu@gmail.com/

v2 is available at:
https://lore.kernel.org/linux-arm-kernel/cover.1798027350.git.leeonion.muyu@gmail.com/

Changes in v3:
- Skip the local capability lookup when the shared RES0 mask already
  contains the erratum's reserved bits.
- Clear the event and inverted event filter enables when their final
  masked filter registers are empty, avoiding CONSTRAINED UNPREDICTABLE
  behavior.
- Reuse the event-init temporary for the shared-mask snapshot and simplify
  redundant probe and inverted-filter handling.

For v2, I tested the SPE filtering path on an affected
Cortex-A720AE r0p1 CPU0:
- All six positive and inverted reserved-bit filters were rejected with
  -EOPNOTSUPP.
- No-filter and event_filter=0x2 captures contained SPE AUX data and
  decoded into instruction samples.
- Active same-CPU observations confirmed the expected filter registers
  and local CPU erratum capability.

Thanks,
Ping

Ping Li (1):
  arm64: errata: Add Cortex-A720AE 4679312 workaround

 Documentation/arch/arm64/silicon-errata.rst |  2 +
 arch/arm64/Kconfig                          | 16 +++++++
 arch/arm64/kernel/cpu_errata.c              |  9 ++++
 arch/arm64/tools/cpucaps                    |  1 +
 drivers/perf/arm_spe_pmu.c                  | 46 +++++++++++++++++----
 5 files changed, 66 insertions(+), 8 deletions(-)

-- 
2.34.1


