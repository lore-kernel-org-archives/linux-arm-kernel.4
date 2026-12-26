Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F475606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 19:35:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Sm8xeOTJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pR2sE3X4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tutd3hPIFOlumowGIZH6ss4rfHxsjnKdYkYsbw3XJpY=; b=Sm8xeOTJr/zbzi
	2PhGMXivtX88HXyLjPm4QCefbHQuAo/7cwqeIjGps1KrexITAQexklBSQyeP39MtIAKpGcIb1hqC0
	OfvUE30/daTvogSfhp6RTtgTpV9F7HW6KDgFYBG0SY5P21VwX6i1bi6GlFioHlUupgrM1eW5KUyHL
	zdnasNwEN7g27cohcFzFYcw7w3zTKSY/hPgbmfzPWdoGOROxg4FIcGC/aJWU3RnFCjBd/5oCD+Pzf
	SZY8PK5d25cGycaFhxv4mE/3Dd3a1ViqdazZR+SCjnRQAqPwGdpo+KgXzh787XPdYa2u1Sk4ykXrj
	O/B4E3KoV0U71wl+FwTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhXXf-000000008M4-4AJr;
	Sat, 26 Dec 2026 19:34:59 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhXXd-000000008LO-3D1E
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 19:34:59 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so32996475e9.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 11:34:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798313696; x=1798918496; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tutd3hPIFOlumowGIZH6ss4rfHxsjnKdYkYsbw3XJpY=;
        b=pR2sE3X4viWw814aYHwO1pVW1vTSzGtMHvq064I/gSTwSDaIdzoOFM3zVmm6XrOgRX
         JqretqqjxUn4Zgn7Z/SLnOFWBGaxFkr/dsvSKfWhlAFtOZZw/Y/dq5F1jk2zl4Ly8C4j
         auRINHLZHT2018KLXhNKOQxOLko9Yu32ovb/F2ssh7PqqE9zmeVFuU9xKTEsvf4qz7dc
         BtgfVpfa0yl1IPKryTKJC3Zz5P2YhBGBpdKoPnzHrRJsNHn8mPj5kr5pOlw5ngoxJ3Fo
         FAHuy1VLerqQdv31nHeaTl2Y4n0Jk20inec2ZFpywFWQCK8+5LGNfU1DG0zgeIaZ8ch3
         NTcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798313696; x=1798918496;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tutd3hPIFOlumowGIZH6ss4rfHxsjnKdYkYsbw3XJpY=;
        b=bBenziyXjqn0lexjpEIrbDHHrcjPsVGdGRLiutLQKcICoyA9DgzQ2UvVUGtMl3OPGP
         1+94DE0XrznsnJtNteLw8WPSkDPcLgIziFUQrpAaY6pU3vAVIlFI5sgyo/kEWIAnwwDB
         UNOJItcNJzvovzOEFVWsmxcGAluPX9KFEZx+xPFn/6Gd01IWWCazpyZFvYIGLgWnNFuf
         wZJ2CzHyhstTzxonHQFMdUaPtQRuG7xgF0TvmeODQEf3uABMBb9v0esK9rHyP3MJlaLa
         fCwOCublrmXlRhYHXN9BqGNebegZR1/6Hz07/ouFtR5arbslMShsRaAmRbINPpIzwmgX
         jtqA==
X-Forwarded-Encrypted: i=1; AL+hErFbc/Ctdt0tj/B7NKMyUeLQUnJxn7Gues+/zlKmPw768EmtXNQFzPl2rWQFYpLgQWP6rqOQL1+IBXqoMZ5QwuuH@lists.infradead.org
X-Gm-Message-State: AB4q+uHKXfNQG5YJ+PsyFfFcGXSUzXLuot2iKthZKK/Kr/FUqIJU/xZC
	Wkx4re+bLj5ueqkjs3oJQ3hdBlR2fwCl9+bJePQV/GWZD4WZTGdSVp3O
X-Gm-Gg: AZFdTZdI0TiV93oDP4viTTxpOEzycuEmT/qzRCnhUcPFsxwTcOYDrXcuM5ItvRoIxNW
	SzgmB+1/N1skFubv8l3EY5bbYRKJJDn4A0Otb5kx7qjvKQg45RYJ25f+HhANVjsBl9769YGyeoT
	1COW5YhUGdhkZ/uMcCftJq9nb/vz1WC5/+YOge5YaySNOT9kMg0ZLpGKDtYQgo/Dvs4q+yqH7kC
	R66dpaAS8QARUW6bkwZgKMatebeVDsF8jIk/wBoF0iEh6WLUWwYMS2QTPwp+LKSSQU9PQqKdvDs
	uBCUK6EeO1evgxwlV+JXzpLi4uRNAe6XOV9rOHwT274Iy0LTpZqVzxxhYiZP+6zlRdzuGwSeiUW
	GIN+TVlzYXhJcCN12I7aT+GJb39YWbGL8T8Ku8tls8V+XJs7QdU95BHfNSrZ0MDgTSlbrBcIzc1
	Sc9d6Gh1akOQW8kqT7pjZ2qCCR6jmfSAUDc3M4XBaZUSyCtSHX2elfkstVnZ2z1eeQbTlpdnxZW
	lm5ApX1mY18KhbmsVmRh+2DtCVwp5zPiEIhccZM9s9rX1RpAor/VU/6TF1n1pB3uMVUbjjH4Wux
	reBqUMiCrGL8/mKpztrlGKmW3mEPwFmG6VeJ8f9e1WtDQAAnjZ9lQ0ef2esvY+MGb8z5LLtBEO3
	MdBRf4b7jNU/3t3ohcMhTgtiWw27ibgQ9R5pIL0piDldXtw0UFyZJ/sOjFsuAepR/8aPSmVKcq/
	AP1kVw+IL7LCHia8CD5JczZb0wHHjV75HwO8nWJQvP5f3NNXp1KtnJabpfJg==
X-Received: by 2002:a05:600c:8b17:b0:4bc:67b9:d1ed with SMTP id 5b1f17b1804b1-4bdcf8e8992mr256262875e9.35.1798313695313;
        Sat, 26 Dec 2026 11:34:55 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a02-3100-b07e-9101-0540-8037-8ace-488e.310.pool.telefonica.de. [2a02:3100:b07e:9101:540:8037:8ace:488e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm537654155e9.15.2026.12.26.11.34.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 11:34:54 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>,
	Eric Anholt <eric@anholt.net>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	regressions@lists.linux.dev,
	Sasha Levin <sashal@kernel.org>,
	Artem Martus <artemmartus2012@gmail.com>,
	Peter Robinson <pbrobinson@gmail.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Andre Przywara <andre.przywara@arm.com>
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add compatible
Date: Sat, 26 Dec 2026 20:34:44 +0100
Message-Id: <20261226193444.71138-1-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
References: <20260810-bcm2712-d-stepping-compatible-v4-0-73f74479539c@linutronix.de> <20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de> <ay5oircIf0RCLGqV@monoceros> <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_113457_971123_DA6A609D 
X-CRM114-Status: GOOD (  12.11  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefan,

On Sat, Dec 26, 2026 at 09:44:33AM +0100, Stefan Wahren wrote:
> Could you please check if os_check=0 as mention here [1] avoid the issue?
[...]
> I don't have access to a RPi 5 D0 board, could you please test if adding
> the "brcm,bcm2712" (with os_check=1) as fallback also avoid the issue?

Both do on a Raspberry Pi 500+ (D0, revision 0x00e04190), which fails
the same way:

  "raspberrypi,5-model-b-d0", "brcm,bcm2712-d0"                  no boot
  the same, with os_check=0 in config.txt                        boots
  "raspberrypi,5-model-b-d0", "brcm,bcm2712-d0", "brcm,bcm2712"  boots

All three use bcm2712-d-rpi-5-b.dtb and the kernel from v7.4-rc3.
Mainline has no dtb for the Pi 500+ yet.

With os_check=0 alone, the RTC is missing on v7.4. The RTC is only
registered for "brcm,bcm2712".
Mainline fixed this in e5406ee19475, but linux-7.4.y does not have it yet.
With the fallback, the RTC works.

Thanks,
Karl

