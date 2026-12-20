Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2203606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 15:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tcYuFcpp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u/9HRXsY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=45c/RhsSNzZCHAlh+WuFyDnDImBJKPLgNJrz5MYyOjA=; b=tcYuFcppWCrj/gPp378cid2zEy
	sQID3VzFleGzivebgPHqFpcYxTyBFFuj/ko8nNwTjmbYOR0vjaQNaIdR61RUz1g2qztSEVq55aZ1j
	z5QZVRJE/CwPcF81rXTEWNPTH8f6+Yml8N/VDaz4oizhll6nd6esymDA44zTyxDdAuiwSdEvXLbnx
	aVb+XJxgbpu4BtCYgByf67rpS0ZA4tuL25yTlD0sWy45Ab02vLvaQYiSWF8KYscY/59neNT3ZrlYQ
	UKGR8d7rhboIESUxZrpJP4FQQqoHtPmtKEYj73NIeuGGXYaxrfe8ykb91OmXSKNw81+yayi4G3xc7
	DqJeWS+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIPr-00000006P8u-2cHI;
	Sun, 20 Dec 2026 15:01:39 +0000
Received: from mail-vk1-xa2a.google.com ([2607:f8b0:4864:20::a2a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIPo-00000006P8M-2Ejf
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 15:01:38 +0000
Received: by mail-vk1-xa2a.google.com with SMTP id 71dfb90a1353d-5f03ccb1e11so1065502e0c.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 07:01:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778895; x=1798383695; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=45c/RhsSNzZCHAlh+WuFyDnDImBJKPLgNJrz5MYyOjA=;
        b=u/9HRXsYkxxUWcAsG6kH/Ve/XCJTzVlC7rXsqcFULqA7kw5+71UmiUve9uai6krit9
         iejJUvuz07sL60iXQk9pZNKyyr4bCOuOuxWCaEharbMGt9mgCOhR1o6MRYsDhVKOe9k3
         oTI39fYareUgrCsni8cpUMukb+cjK3DwsgJZsEnGzu8ZidJd5E1m8Ix/rGUOcDLxKiFk
         MCdCoqJDd5Q1hlHrN0mcrQO3FEKqxsjZbJT00mArLbNbvWkETkT51nEhjM4hQEoUk53M
         DWoQfbjzr36ZZC6j3ilCKLoooz6Atpc6siWLVzDiy4lH9uq1zpKLd7Pu+vB67ODG4gqt
         wmxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778895; x=1798383695;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=45c/RhsSNzZCHAlh+WuFyDnDImBJKPLgNJrz5MYyOjA=;
        b=Jviy+OyQP3s4enhqAaYKGRsvNfK/4L8Z+HL1+ZUii14W9Dpo6FEGqgIrSlbmza8g5U
         U2fCeEcftyyQEsSMKoYF2nOkXRBJr5421tzAQHbRLRDeoW97MJfl60ivSO/B6UraFviw
         94okx/9xwV/q1p9b0Z0+jmz67Ck/iU3grRjqSplaHTiDCsA0y36Ha0K1/P4wSmrgiM7T
         3jboI8MdyOzSNw8XxBxf2yRdxQIbPWqCdlWfuIUlSlfzKb/KeNBNfCtmHPfTmYb3sMHm
         JgzwHNYgdKMUHMIghxDi5dffAjQ3VPICYd9kVfR23VnFlwmDuCy4YtCGueg2OJt1yTDP
         t0+Q==
X-Forwarded-Encrypted: i=1; AL+hErGky+y76TO66jzwefjyMi1RZmAWTxrD5u/ceurgIwwAyEPvKci+rllXBJerW625WNM1HTEMdXl8YthZl9gqkYvG@lists.infradead.org
X-Gm-Message-State: AB4q+uH7vGJsRpWPO3bFGkkaVVUmaFH/hbccjE7aDlZ3/juSEaf5c+af
	FsbbtZCIpC1w72d0T3K745aGCb5bl6dI+9/FYp88hK7IhR1WfzKCm9of5eAwRpyzqA4=
X-Gm-Gg: AZFdTZcvwESDcfYGUuc63skEHOGXTmj9w9vvY/2HrTwVSo+iZkkKXqdMV2tZhpHT75b
	rm0uqtoB7C43bjVS+0bjn9q2JAHTyBBy/qVcCfHoHy+ipI3Dl92zCcA/BYQZvVhDsN02Q8uwBqH
	lT13KH681EyYxWZgNiOoSv+RMHR2FlcOoXEMVqi1B1oZ43GoXAYtZJCTvdCtYD9SXnWcmP2+WUl
	zq70AIpm1QwlrL74v38JPCFRy16XtlslbWkGMoejgkPGYP0bMniYSOibsALMKfFLSjQGPtmMXZH
	DckgxrIdg2B5BHsb2rXpnqX7ef4+bbF0r6+l6RomL5WF5NN4V3jMfyPnVhLwexe9gPAaRZUtGTr
	jSafRTHDGTfCTNa00mtI6X+R4ptff5ZBAZjmQW8pdcqeFatr6wLCAJIHqfPusjwe0rtEagd2zeJ
	3cZx9uh9TsdFXpgOBQE8HOLDg7ptY4qkM/h9vuvbdnphN8SbZU2+frjuo/DWv8fCmp/WEU5Pk/2
	ZJh7GxvAyQmbBXkN+2mi/1UuK4r+l9B6em5wFPxnPZVPMG/vEsIuefS7vgDp3wy87odzW11S1Ov
	7bVmvTq5yVFsIO2xqRA4i7/XNdZQNG8zYLTyROZC5CbMlDO5LP8QqOX/U3IsnT5eA/zpDWaiUrb
	gkZEGRG6ECUGMrg3ButqpZb4WgqjQYO/HoHTreX3feefYa4MvZUbVRnuQfjG+nsBnBcojsQxCiS
	KVJv5sdyyjQRS1BZx9VqL9gg==
X-Received: by 2002:a05:6122:208b:b0:5f0:41a0:6063 with SMTP id 71dfb90a1353d-5f1d9f041cbmr1020451e0c.14.1797778895026;
        Sun, 20 Dec 2026 07:01:35 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a36b2a17c2sm455766241.1.2026.12.20.07.01.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:01:34 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank.Li@nxp.com,
	s.hauer@pengutronix.de
Cc: linux@armlinux.org.uk,
	kernel@pengutronix.de,
	festevam@gmail.com,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2 0/6] ARM: imx: check ioremap/of_iomap return values before dereference
Date: Sun, 20 Dec 2026 15:01:04 +0000
Message-ID: <20261220150110.17055-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_070136_581275_B6FF76EC 
X-CRM114-Status: UNSURE (   7.89  )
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

This series fixes missing error handling after ioremap(), of_iomap(),
and __arm_ioremap_exec() calls across arch/arm/mach-imx/ where a NULL
mapping either falls through WARN_ON() or is dereferenced directly.

Changes in v2:
- Add Fixes: trailers to all six patches (per Sashiko AI review).
- Patch 5/6 (src.c): return -ENODEV in imx_src_probe() when src_base
  is NULL so the reset controller is not registered unmapped.
- Patch 6/6 (tzic.c): return -ENODEV in tzic_enable_wake() when
  tzic_base is NULL so idle entry does not dereference NULL if
  tzic_init_dt() failed.

David Maximiliano Hermitte (6):
  ARM: imx: pm-imx6: check __arm_ioremap_exec() return value
  ARM: imx: pm-imx5: bail out and clean up if ioremap() fails
  ARM: imx: anatop: bail out if of_iomap() fails
  ARM: imx: cpu-imx5: return early if of_iomap() fails
  ARM: imx: src: bail out if of_iomap() fails in imx_src_init()
  ARM: imx: tzic: return -ENOMEM if of_iomap() fails

 arch/arm/mach-imx/anatop.c   | 22 +++++++++++++---------
 arch/arm/mach-imx/cpu-imx5.c |  3 ++-
 arch/arm/mach-imx/pm-imx5.c  | 20 ++++++++++++++++----
 arch/arm/mach-imx/pm-imx6.c  |  6 ++++++
 arch/arm/mach-imx/src.c      |  6 +++++-
 arch/arm/mach-imx/tzic.c     |  6 +++++-
 6 files changed, 47 insertions(+), 16 deletions(-)

-- 
2.43.0

