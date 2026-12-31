Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB02606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 05:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SNSqf+4s;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i6rpQsit
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hJPWJM8GPA20/mCKIxl4dPveIsdZJ2CZYK6MzAiB7zw=; b=SNSqf+4s/Nn/Qg
	Z7nu1jQnoJXLKLvyT9h45JzshteBCxyrbK+H2wdLQ07VtnXpf1TDsTVbASOteF46XwowoW34h3eSC
	GjHYomgFiukMavMbC+q+AuPH+ZqZ179VySZ1QvNdLHPnfuex0MYRlnxo3h7JRL6Jo7V4kjju23sli
	aOyo/M+KT2R9fOGlu2d4wE/B9RJ3UGfmKiDrZaz8C7F7hJy3gmJvFRu9UOl0Elj4AGfM+Y4Cnpks6
	RAIuWgTuriiTiBGqEGFLbEykUYDQPxznxj1bMB3uaDvOx0tB/5z5DkvSSB03Xsc5RifXwRVPyDhop
	omqOARFSHEgW74M+vRyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj95j-00000006vVG-3Psr;
	Thu, 31 Dec 2026 05:52:47 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj95g-00000006vTi-1BJO
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 05:52:46 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-38aa42d64daso13114318eec.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 21:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798696363; x=1799301163; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hJPWJM8GPA20/mCKIxl4dPveIsdZJ2CZYK6MzAiB7zw=;
        b=i6rpQsitGdPKy+F4OZJcvhWamHGYM+p/X1UTrMcn0US5aWEruegzZ6J7F+5jd8bBZU
         M+o71iJkTf6oY4dw6+PQUH9ClW168UixJHwtB8iZJW8tfW+8jqBErpuNZAJcQhhFsdUB
         q0aF1c9v9hnw8nIBRenuXWKf3d9pe9eSPMMyzugglYNfR9UgEihIHBQbrtLRUs4o0AWF
         mMEjUMBHIsoArGMxKq3TblVWcRQRIOxonTFu2YzI1jjownWg+s0RHMEBhomnSaUDBi8B
         +PcBf8gcp5G8Jask5qeyLM4IbdhPbFkC9+wB7bG9XGvOhn5V61qqgakw792rjlbZJp4U
         dYxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696363; x=1799301163;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hJPWJM8GPA20/mCKIxl4dPveIsdZJ2CZYK6MzAiB7zw=;
        b=d0M0JJqJUXxj2gHPzTyZLTJZfUSNyBjN0o8W1hoQb4VwtNoAmS1pTeFg5R//fhvDP/
         0gV3DpyucujsuYJAo0ReFy0mC7JTun1FrtGjABWYv9dxXDdL+Ov0kLUnJjN3s5Lp37dQ
         V7Zpm3+kJWDbDOAnvBBvdBbCZsJU5ewKE36HKxEZBri58TM77EH1CgRX9mvIlcmgYjBX
         HLjudHbDGHlWLMyGFD9TVCXRLF8+5J9iwAUdcdbuaxrX/mUR16uNLszPxSf1T9RSq8zj
         EEuXvGz6ulKiI3uWfpAOVaq170LcAOz+NlG9iGHic2gtTJCI5mWeoj9zsfQ0tpr68n3+
         uQ0Q==
X-Forwarded-Encrypted: i=1; AL+hErHE6XTu/1yYzQeGlWDhyXtQ+5Xd/UPxfFHO+0REVrV0IASHKcyPxw6YpNZaJqor936zvu3jgLgE3aUvlC4Qgda8@lists.infradead.org
X-Gm-Message-State: AB4q+uH0qUkxR3JnSolkJJXdtM/KpIqLHw2veODG3da4cVykXAE/T9V4
	FkViZRa5HF3nhH4Dpv3Wp5/twwEk+9HpKuT3t+Tf6OYYc1p7fPDQo5qZ
X-Gm-Gg: AZFdTZee4f3/XE3XXKRNxVSE4zFUj8Opw4mh0vg6VpIje0XFPblC4sTeKvN3FBMmAbM
	AKYeXZlAUYjEGNc7+gLIeYrtTVmn6QBySQBxuW1oGjQh8/K+OWaZKQMB2E5esIvrBt/ztW1GGmr
	rY1JbK5mJeFW3ebBd2avJymhDFuC0x4KUKp8EEbEo01k085bec6elLEiL5hKtR1BMWXKYpta5O4
	FdOsbBK9SKLm+o/nnexJ6TbG68UyfZ843HjhRXtM2i5mbOlh5K/ePGCQtuePXmhFgDGhcHhltvp
	IQUUUFyWjq5zvW9DihzAS6z6SKsqHxvZmxXtcLR22p+/kjA2Qv9RWTLiyAcUXtPs04495HnjXh+
	0tyWg1Ur0+W2vVEA5vn8Ko/WtPL81Mm9kih+NqEH39SgKnIf+oPq5ja1BxVnWITOn3puztAtyKi
	sQ/UdtbuMqudLh0q2hg4IznbJvBEYdqIgIi3DAH52doXwHo3zHlQpoR+I4ADS3XylMNrT7T6sr7
	aw5/qHfmaRza5wreW+7xbFZCotf4elFNLpYe9MhtaOBp4xMZlk9qqp7NumWz80iOFnvNSgDeA3o
	hT6YU9Vu5ycVci2FS9ppIsnq+dpHcIAK3es=
X-Received: by 2002:a05:7300:dc05:b0:38a:45de:f6d5 with SMTP id 5a478bee46e88-38b182d2085mr38009542eec.7.1798696363276;
        Wed, 30 Dec 2026 21:52:43 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm67565293eec.22.2026.12.30.21.52.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:52:42 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	=?UTF-8?q?Andreas=20F=C3=A4rber?= <afaerber@suse.de>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Cristian Ciocaltea <cristian.ciocaltea@gmail.com>,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-actions@lists.infradead.org
Subject: Re: [PATCH net] net: ethernet: actions: fix remove drvdata and teardown order
Date: Thu, 31 Dec 2026 13:52:36 +0800
Message-ID: <20261231055236.2177185-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179864527800.3287.1547228444116096768@kernel.org>
References: <20261230153421.1756984-1-0xbeac@gmail.com> <179864527800.3287.1547228444116096768@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_215244_347600_094CE463 
X-CRM114-Status: UNSURE (   7.97  )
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This issue was discovered with an experimental static analysis tool we
are developing and confirmed by manual code review of owl_emac_probe(),
owl_emac_remove(), and owl_emac_reset_task().

As noted below the '---' line, the patch has not been tested on physical
Actions Semi Owl hardware; it was compile-tested with W=1 on x86_64
(0 errors, 0 warnings) and validated in an x86_64 QEMU guest with
CONFIG_KASAN=y using a DT-overlay harness (reproduced the pre-fix crash
in owl_emac_remove() and verified 10/10 clean iterations post-fix). I
will include the discovery details in the commit message if a v2 is
needed.

Regards,
Yuansheng

