Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69506606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vUmlH8F1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rpe9P4Eo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=chV7d6w12rsjjc12b1idrgvzt2H/f9eQ+41Tg48bZv0=; b=vUmlH8F1yBufpKYuWMiQgJeEQR
	8kpnGQo4KiimIlPk+kt5EPK7+1zzF53GGhBSwL8f265Zc7JGIxd1j25vyyPmaFKbEG7iDCQTMzfOF
	BH8gxEeAQVmDkh9jfh7kFfThSHXWcS8+q1aqqrNAcPSheJQ2uVbOzcONuaTbj9FMhnKH+yYBlS1cS
	Lh7TmZNfsKyRArfT1OZK5AZ3T0xsJqgbGau+Xzm8QBsp4R16WSkd/bB5kDTSO0uYeaxkivHaUv19E
	sfu5pFclzR0HTWxUKq27eAQWIzemi69K3rZAqf4A4qNsxSYDg+LOdMTpQUph4swzRYSv+0COztsl3
	Dxotl6AQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCwx-0000000C3nR-195H;
	Wed, 23 Dec 2026 03:23:35 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCwt-0000000C3lk-3Hyy
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:23:33 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so10569205e9.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 19:23:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996210; x=1798601010; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=chV7d6w12rsjjc12b1idrgvzt2H/f9eQ+41Tg48bZv0=;
        b=Rpe9P4EocMVp91/niDC+Km3vHcS9zlHKEHWa45hIvD9KYmaCwltpBIeoS6RySTL7wz
         AdH+iOMYURzwqIp9u+YX7Vrb4Nb3bRdpd1ygRd+N+b6NgxrJYaRuYhAgIwTGppBmZu9y
         VD0bLtv7qW/gGCuCx4jNVY/JIWm+6jQyj1jKMVCNHt1m9daH4hOkqfcZZhlLq6H6YkOR
         gPcPGf6zXaWTwoHV7XcGgatonH74LdTnWEvJcTepj5enbE+EAuYYm7JdjUx08kPuHeSs
         y3ETCrvSnxJEjuU9qv6MLxnHuec7YMnAe1keUDDGtQ8eXFEIFB4lyGRSTlaL4iDx/ZP7
         4e7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996210; x=1798601010;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=chV7d6w12rsjjc12b1idrgvzt2H/f9eQ+41Tg48bZv0=;
        b=JZtHLhDg8wjAzjznfzOaouOcmphMKXRW4r4LHW3+7h8QaG/zpo6m7HzARC33NFYKnP
         la5+u+2zWSjvGPSpeGoBztJf5GZts/vZiDNDvjpOIMOtBrkeLolfhbxSb/sZ9wFsCacF
         sr3yG7bG+ubk6jzQTSb9yDhSTmxZwbry60GzZQGM5+roeBp2M4O5kNEPKV6LvKMuGI4z
         PDQT5ef/wstrJqsD2A+VJCr0ua6kSvTfCwYRzfKUdTh+dw/NISzoNWpdzxyPUIDUlEOh
         b+Ia6Nzz2EgPPnX8Tz1SgxatDCVomyoQBJvPx0kKd8yVina1lmZfza7qXUAZNSOA4zsp
         lJhw==
X-Forwarded-Encrypted: i=1; AL+hErHKwa5jyc0eyrNElf3d9P0ujBtQ2f4x+H612jd5Cmk7iW9oAtN+zC1VDM4kDyjGeSy9ThH8ZCTdEVrNt+CU7glF@lists.infradead.org
X-Gm-Message-State: AB4q+uGPxPSjAzJfK2DHvvxIVJRCVZODLhUMntOyakwXQ8w/MQwPKzOl
	EvW9RmuukAFPZAVlpCa69X+ReIX+vuf3nn6p1DqdYf7grRDB8J1UP3oV
X-Gm-Gg: AZFdTZc2LhMCKBvuPzerH4jJ1nLR7g+gTcSgnk/YDjOZWMy0SFpvQNdARJdDO3Lsfid
	jhzL8WcTpMuxQiVf3KHphycxPAyEfy6jKcQ7Lc28S3r93fLKUiZs958nONLeofYl5eT6TBC/TEH
	67uATh89zxGKUmJ1/ZuGKycT0XMSRMQgp90mTjBWzppK66tdg2JuulOaKPY9y5nZrV9gvjhWdwx
	5xiqNlMj6ltTSgGv20fpdnIDdQrDSRfmF+WYAtTDWlw/t68bcycePvoJWZEqbfJJnVewGPxmV84
	jHKbGIOhVsSrgWiZm9xCLyu2kcN7k52YjM6w/zcjyzqfKaA3XTAixtYEjNblvkG/UabxCd9nrzs
	XiN+iC9SRKY3e4cBvbyRZMyCWvemwtDrTb4DnJ002QlsVLhvS7qKHPb8HrTXRvpqYD/XijUEU6T
	saEITC2wVONIojfpGYr4WM2EfFfZlWtPmc1WAzhXekH0jik/0OR4loUcO/TChdkgBT/lNuFDl2I
	LTGxfv/7zzxEezAqMYf6afMizA0ItdtV+2m2gfgN9QSrh7oejyWmxLNzxP/2s4fR/oFX9RK9Exj
	vHoLbTEXL1t2e+6MFPQi6Vqwvd1U9yzcaUJzyDuK+apvX+MSPpSLLdDOBt9I
X-Received: by 2002:a05:600c:46c6:b0:4bd:d54b:90e1 with SMTP id 5b1f17b1804b1-4bdd54b9cb2mr44733165e9.11.1797996209610;
        Tue, 22 Dec 2026 19:23:29 -0800 (PST)
Received: from shan-YTG-XXX.. ([191.40.27.22])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm1330037f8f.11.2026.12.22.19.23.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:23:28 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: ulfh@kernel.org
Cc: neil.armstrong@linaro.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	carlo@endlessm.com,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com,
	ShanShanZhang <shanshanzhang711@gmail.com>
Subject: [PATCH v3 0/2] mmc: meson-mx-sdio: Fix timeout races and thread IRQs
Date: Wed, 23 Dec 2026 11:23:05 +0800
Message-ID: <cover.1797996154.git.shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_192331_836920_7CF6BA52 
X-CRM114-Status: UNSURE (   8.71  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 1.5 (+)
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

The first patch fixes races between command completion and the
timeout callback. It gives one path ownership of the command and
arms the timer before the IRQ path can take the command.

The second patch moves command IRQ handling into the IRQ thread.
This lets the driver keep its existing locks on PREEMPT_RT.

Both commits were built for ARM Meson with W=1, with PREEMPT_RT
enabled and disabled. A userspace harness with mocked register and
timer operations checked IRQ-first and timeout-first completion,
response reads, and command chaining. There was no hardware testing.

Changes in v3:
- Split the timeout fix and the IRQ handler change as suggested by
  Sebastian.
- Run the primary handler's work in the IRQ thread and drop the raw
  locking changes from v2.

Changes in v2:
- Explain why v1 kept two handlers. No code changes.

v2: https://lore.kernel.org/all/20261213123222.218791-1-shanshanzhang711@gmail.com/
Discussion: https://lore.kernel.org/all/20261218072923.kODyqLs7@linutronix.de/

ShanShanZhang (2):
  mmc: meson-mx-sdio: Serialize IRQ and timeout completion
  mmc: meson-mx-sdio: Handle command IRQs in the IRQ thread

 drivers/mmc/host/meson-mx-sdio.c | 95 ++++++++++++++------------------
 1 file changed, 40 insertions(+), 55 deletions(-)


base-commit: 7cc687aec9c3ea7a341d9e3f691266c67ac5c2f3
-- 
2.43.0


