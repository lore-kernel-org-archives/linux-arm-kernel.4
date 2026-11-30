Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95D09606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 17:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HqrfQ+j8;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JmLmsFdF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=MOfxGf6VI0XFgORwKZ4VAu9VRsFuW+8VNl/VAJYJPIE=; b=HqrfQ+j87GsdxgoFk8r3oVHB+f
	c2F+EnaMR6A/4mq70kN5zbGkUcyIaOOG7TZ1quyq721It9sAFYhv1TjpSQRcdxEnH2EKeboCZ7lNf
	aS8FSLBVcWhqPemuOky1nKSTjtzXB5pPcyEkd6sc/hD/fUk6XClGLoGngsnhHLg2mY0eRuo391/T6
	4r0AlfgJ99L1h17krK3YyYzpEZch0JxWb87TISkLx0pR19Wfh+GBDR7lE9f6riojCouSF9wFIq9+t
	HCeA4vr5ceamuGrssSqe7DOVi5LSFRH77kKaIWuEv0ZvN2j1JrqEGIDQM5ljGbwj/xVIH/ZQ0Osrd
	QzGRV7uA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY47f-00000005FJ0-3uNd;
	Mon, 30 Nov 2026 16:20:59 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY47c-00000005FHv-3KGl
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 16:20:58 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so97572005e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 08:20:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796055655; x=1796660455; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MOfxGf6VI0XFgORwKZ4VAu9VRsFuW+8VNl/VAJYJPIE=;
        b=JmLmsFdF8fYfrnDivOVE66eVWBaLXP2L1yHqG0TQfSc4rgqqwEgZQUwqJQqKNnJULZ
         P5dssXG6Ng8CBhufiwDWKwqLiN3T4mUqhi6Vdq/HX2DcfThROZGpdKBwu5qoJrBN+vJb
         oz5o6IWjcqx5JFwYJU9+zmn6ud/qQCrrpFS6NydD1hoIgZrPxLhKEHXoSNjZO+ytC8b6
         TT7+QZkWlFPmnXzXZnlKRJdXOrsEz4IHz42d7NJ4bZcd8dqmCGT0Y2ih67Nl2gKl1QQh
         N7BOqdwmQu2tR0eg8b2RG46xtCgcTIc4DWurntdvQuy75AxfSNweOvu+/OSW6hOsl554
         BGvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055655; x=1796660455;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MOfxGf6VI0XFgORwKZ4VAu9VRsFuW+8VNl/VAJYJPIE=;
        b=2FRmYgflcaubrbjJCL+B23oAG7+eH3PeQi7WZRF/+JI4epcdwS0t4o07Ju2NmUuoGe
         IYs8RTFSIvo14kyI4OyShyHIlf6NPOv+N8H0cDSbY5f9ZRYxhaQrhV5lqRLT1wHHcW2b
         Dv4taZcZG4TY/RnQmaKAOtqWJi9Hr+Z+c91GEh9ziQiBQ3mWmuFIKGizFCDPsMb9sCeQ
         bsvjjUBbqqh7FKg/lFMR39cDMIztHb75lDGTEZ+/XXATRa8EV0LzEUoIWXImy+YSP1eI
         0QV4cby4rPou+YreZIugk5yf6iAsnHvvarq+hS5q+ZHcMHVkJoIRzV6b+ISD/82Kxngq
         l84A==
X-Gm-Message-State: APuU4Z9juWeqeAusC2TcRz+uLAt423rdTYiYUCkPeYBFQdGX4D3ywHmJ
	wNMtRzUUN+tTZ1u0+pnpn+WN2s68YU2gYh80TygRESmxgsoH1bEVRhdYL/FvJQHjKfk=
X-Gm-Gg: AZFdTZd+8tiEH3TTb6zilGbpTOxdTJ1ruzlU81oDfrG1edT3VopHsder65MIiSlaQC7
	t0V7vBSx3JjmdvpDd7NM4a2rfe69g7MY9V6fbA0h7s8HIIycL92sYO8r4I99FWHOwfiJnlMvtHj
	OwuhXd4T2L37Xa+ljDSSFvbajCfVPPX8j1+B7NtQ/PMNFywxq9K2suOqzDpQuLejv3aLtkTF3V7
	lvXofheeAqGn0nQkygJ+LqJ46H/I3cWEQGOgsndnvCyhMt3SRn7Tiay0E8LV9U3O+P+mH8/rDOY
	eaVNlLcprgFCJk/JT+SmpHUd3vewm7y6zhxPSkcX/qt5uAq6AdQEFz9SvqOEJArzzLYX54462GX
	TnD7u0zwAM0IK1r0AYSvfxsZV4W+NSRgt2wuULr1BLwaYM17duoPGrV0LgGmRmp5I9Zf+6CDukP
	O1cOGe61eSwQmJLCGnycfeu8/czpQEms4pY1+q1hFkVQRVWwIsDzMGJRzgOn5frJvSysAW2jICA
	0TyGd5K/rA5QJ3K/LqZxL8ZXpuGWmbLx8Tj3XjshreDBq1xtKHnJ2E57OA51RvSsTs01nZLwpKk
	IySaLXo6lWR2EhRxNwY29uCtCdYTF7PIHg==
X-Received: by 2002:a05:600c:638e:b0:4bb:6c5e:b006 with SMTP id 5b1f17b1804b1-4bb887e265fmr647588895e9.3.1796055654983;
        Mon, 30 Nov 2026 08:20:54 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm66295253f8f.48.2026.11.30.08.20.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:20:54 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Subject: [PATCH v2 0/3] perf: arm_spe: Add support for a 'software' discard
 mode
Date: Mon, 30 Nov 2026 16:18:23 +0000
Message-Id: <20261130-james-spe-software-discard-v2-0-0d30ead79c6d@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAM+hDWsC/33NQQ6CMBCF4auQrh3TNhWpK+9hWDRlCmOUkhmCG
 sLdrSZuXf5v8b1VCTKhqFO1KsaFhPJYwu4qFYcw9gjUlVZW21o32sE13FFAJgTJaX4ERuhIYuA
 OmmPtTUQTvPOqABNjoucXv7SlB5I58+v7tZjP+mMP/9jFgAadkkbnoovenm80Bs77zL1qt217A
 zXxfSTFAAAA
X-Change-ID: 20260804-james-spe-software-discard-87691ce1a949
To: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Suzuki Poulose <Suzuki.Poulose@arm.com>, 
 Al Grant <Al.Grant@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_082056_851248_9DA37966 
X-CRM114-Status: GOOD (  13.88  )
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

Add a mode similar to discard mode that we get in SPE V1P2, but without
requiring hardware support. It works by allocating a single page in the
driver when opening the event so the buffer can still be programmed and
SPE enabled. The same page is mapped multiple times to make up a 4MB
buffer so the full interrupt is serviced less frequently.

Unfortunately we can't rely on userspace to do the allocation because
the existing HW discard mode came with the relaxation that an event can
be opened without mapping a buffer. Therefore adding SW discard mode
without doing the allocation in the driver would break old tools. It
will also be useful for very simple tools that only do raw
perf_event_open() calls and don't want to mess around with mmaps. Tools
also can't do the hack to present a 4MB buffer to hardware while only
being backed by a single page.

Discard mode is used to activate SPE related PMU events so that they can
be counted by the PMU, without the overhead of collecting any SPE data.
So it's likely that simple tools are using discard mode with only raw
perf_event_open() calls.

Signed-off-by: James Clark <james.clark@linaro.org>
---
Changes in v2:
- Add warnings that discard mode is in the expected state in
  arm_spe_pmu_begin_discard() and arm_spe_perf_aux_output_begin() (Will)
- Call arm_spe_pmu_begin_discard() in existing condition (Will)
- Link to v1: https://patch.msgid.link/20260805-james-spe-software-discard-v1-0-0ff0e44c4c92@linaro.org

---
James Clark (3):
      perf: arm_spe: Factor aux output and flags out of buffer fault handler
      perf: arm_spe: Factor HW discard mode out of arm_spe_perf_aux_output_begin()
      perf: arm_spe: Add support for a 'software' discard mode

 drivers/perf/arm_spe_pmu.c | 211 ++++++++++++++++++++++++++++++++++++---------
 1 file changed, 170 insertions(+), 41 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20260804-james-spe-software-discard-87691ce1a949

Best regards,
--  
James Clark <james.clark@linaro.org>


