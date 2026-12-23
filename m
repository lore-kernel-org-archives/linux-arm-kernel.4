Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28D1D606A336
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 06:04:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G64a308Y;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tJN7Cb6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8roNMk5qSbtw9XmUvlrgMCVgrBNeihGnB1OfIWiQwRI=; b=G64a308YLZYddjpxEIsuzTx6n5
	tzzlkB/V0/wdw86yrA0JJRB/sZ8eiyd7uiUIxe8g5zPuwQpEZUD65T8D6TWyOB/KGq/2cc4NiOwsC
	OnkOnZuJJ3s18oUI09p72k7+uG94v5lBeNowVGDfFzJOuHBDeliFiVaHoRRNokIm7QRuzDn16PTb5
	LuVH/Nmgc+XKKnwU7I02EJeAPmZmKj+VvUvZr3NDkw1xiUJB3H7aTFHdtTZ2LGmtzF7l3IjsFMazE
	z0x8/LGZwTrcxnz+6Gjojyfbj7D6GuiFNiz3kWQT+C6Qrz+t0G9Rs4fgwtiwpKpLgCdk7kSfDqhMn
	lInx2wRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFT1-0000000CWvR-3zha;
	Wed, 23 Dec 2026 06:04:51 +0000
Received: from mail-ot1-x334.google.com ([2607:f8b0:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFSz-0000000CWu9-06gg
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 06:04:50 +0000
Received: by mail-ot1-x334.google.com with SMTP id 46e09a7af769-865e37abe77so1001871a34.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 22:04:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005888; x=1798610688; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8roNMk5qSbtw9XmUvlrgMCVgrBNeihGnB1OfIWiQwRI=;
        b=0tJN7Cb6ENRl73XS7CX+K65a0XqD7SgBNPv7GUe408jD4q3tFwrz9zN5pNij0QB0G5
         F1W55mkNGA3gN6x9gK5T2zZAjIfu759FwNY9kve0dvxM8TGW2eT1opnBCd0/idY9XHkC
         mdTUAfkqZQEEWAh4Ysf0tecqVJeQgn0ZYpq9WEulI0OfhJ0rzRJelgfNoDZhSjVINxNG
         VeEAkymLhZKz3xPdqxdZPFVUOfNY4++AlJdZ0rqpcciJZupanpXk2nSMytb/lGY73/j2
         KwKNXixaGv/mO1rofpbz4ILTYF3ryB5eGR7nI85ZKpt7iCfH4cn3tsDJ3ob721wzKRi7
         UIfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005888; x=1798610688;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8roNMk5qSbtw9XmUvlrgMCVgrBNeihGnB1OfIWiQwRI=;
        b=kGNAPAeqweZm74kr5bPinXQdXilB2GehPukrVkLraFL829sq0X52K+zfR4tG8j8Q2y
         YAgNw8dSQko2VinKeYHm7cfYnGyzFaSP4bhA8dwjH8nBpluRO0z6gF3Trsp/Tw9aXSm3
         WEYU0hMWOOmTeMFBleOR7JjMQr8CdLq06+fTHKxaiQqOaIrdRhXVSyBn0hpOht5z70Mm
         45DH6GHlPSFcuLB02sC12FrMJFLa3SoedM8nB8jvv//Nm+/zpKshId7fDLP+40zaaTcn
         d1iN58PKmSfw3kbWClzk06gqrijpLx/iXzSAGxT0EOOfpk2uo8irU0DWdOteA6O/nFqf
         r6Mg==
X-Forwarded-Encrypted: i=1; AL+hErG3qlTRXz7MYy2+xDirAbLBdMUuiwCzaSYXg3X4mWkWDPiL71uJOimXias41oJK9BP0noBcGJCYr5o5QvUmfR0z@lists.infradead.org
X-Gm-Message-State: AB4q+uFEKqZc5f+SRz2tvgUQUR+1PA5Ch+gy0qtDBogx1EhmTbxurY01
	GBQH5ryP1LOOw5M/yY8I09w6I726RMZ+dglHp6Y3t1tM+kuRMGP+pjlG
X-Gm-Gg: AZFdTZey5FbNvzx9yenJG7oG4G+khJa6zozsFCXQlpGwauoP8+wGct+8FciSoTG/FGp
	XCfdi+ub1mIwxGu431JGAE1uNieFFX+oVIY0YZeZrenAOskZ8G3N+06Fzd0zT6lCCkZJ/M/yKIN
	FqZb4HVwloJvK1gfGhdOjBLtcVdxcw+WkSURh+gmJSb2/watRoX2QuV+CjpMQJoGVGNV8G6qSUh
	Y17KiYvZMid3BvGGqECmMUHwT+2xdw0z1gAmvlnYSOL2oNmkMqjXbGhkfN8NwOgSFGjv6iEunSs
	s8B1vkZ14TietFmWSOdQLAx8OGHU4OJ1SucLNmXr7f+d9AL/rySiAX5PXmbn4Xe3R3Xj4nTowP1
	01rOk1T6BfIgqnx7kShgJa5r+GVZDGB3gNUzG5s6CvPgJAtIVgyIT+rTDIHMoCHTCdQcHlTK2ab
	iD6aWQLCeSa0mz1mefguJFtqwcrnp7tcY8zSJYMKNsiiiYrN/omk69UpLEcGqaO/REQBj/5GFfl
	JoL9MKVR+RUoC6RDq+RrgRLC03nLlRCagVgTksBdv4+exQUU3Matr4Bvyujb6CRtaCYkKHwPXlO
	PiufaQGMxlMKoGEdkbsJCLw4cz0AonjtEjTwWMkUz8OK8w+HEN6oH5BQjZAH4sHBSLrfeQir8ZV
	8BL++ME2RxRu1neEw7fPyNTAltXQjV8inOLpdhcsV6Quo6a5YmtWKUY/Ob660W3IXJM9MmYg6qb
	LflnNMCJEBt6xKlS86jdLbYhSnC8lNycxBQQ==
X-Received: by 2002:a05:6808:5395:b0:586:be71:4deb with SMTP id 5614622812f47-589a2a29970mr4122287b6e.20.1798005887848;
        Tue, 22 Dec 2026 22:04:47 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5855fce4002sm8851113b6e.0.2026.12.22.22.04.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:04:47 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Gary Yang <gary.yang@cixtech.com>,
	Fugang Duan <fugang.duan@cixtech.com>,
	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>,
	Joakim Zhang <joakim.zhang@cixtech.com>,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 0/3] ALSA: hda: cix-ipbloq: Fix teardown and runtime PM
Date: Wed, 23 Dec 2026 06:04:18 +0000
Message-ID: <20261223060443.2802765-5-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_220449_067508_6CB61DA3 
X-CRM114-Status: GOOD (  10.63  )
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

On the CIX HDA controller, codecs can outlive the controller buffers,
and the probe and remove paths can leave runtime PM in the wrong
state. This series lets ALSA free the codecs first, rolls back the
clocks on reset errors, and keeps the controller powered until ALSA
teardown is complete.
---
An LLM helped write and run the tests.

Tested on this base with KASAN in a QEMU/KVM x86 guest. No Sky1 system
is available, so the driver was bound to the registers of QEMU's
intel-hda, with test-only changes to the register offset, the access
width and the interrupt setup.

- Unbind with a codec: 44 KASAN reports (use-after-free in
  snd_hdac_bus_send_cmd) before the series, none with it.
- Reset failures forced in probe: the clocks stay on before, not after.
- Probe without a codec: runtime PM stays enabled and the clocks on
  before, not after.
- 24 unbinds with only patches 1 and 2: 3 clock enables are left. With
  patch 3 there are none.

Built with W=1 on arm64 and x86-64 with CONFIG_PM=y and CONFIG_PM=n.
CONFIG_PM=n was otherwise only run in a userspace test with stubs.

Yuho Choi (3):
  ALSA: hda: cix-ipbloq: Free the codecs before the controller
  ALSA: hda: cix-ipbloq: Disable clocks when reset fails
  ALSA: hda: cix-ipbloq: Balance runtime PM on teardown

 sound/hda/controllers/cix-ipbloq.c | 62 +++++++++++++++++++++++-------
 1 file changed, 48 insertions(+), 14 deletions(-)


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.56.1


