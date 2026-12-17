Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 597EB606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 10:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iWwuQvkk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EQtZxWYW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9WCfBqd0kcS3bI5Jk+ptlMdZqVs1efTS7+jG28WOTDQ=; b=iWwuQvkkJ3IYEWOdH1Toxok4k7
	1hyVUZQTK+rYaTHIhx+7nBny2QItjYGs4WqJP4aked8iFjeKhu9Zj/MDGzZxdOx1erwDHi5jI/O9z
	4qYEQqlR87O1n4s4GATR8iaPFbYzhFXTnvtI7c3D+DbCK2hWoRhr5ZKeO0TGykCzWbG5ROxS3I3nq
	GpjYF0XuW6ayVn4wRlMS9ov3KnGx6qcOhFwHsefXiM8ALx/mTPp/5awW6xiEG50e+QP5k6vzCKKSV
	L2londCMZ7f2AtqvQqFBUs+GK3gL6JbwCqWhDlzaOKrSSx9D60yKQVY5340Z9GkWif1eO0l1ZQ7y4
	fvwlFEdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8J3-0000000GLS3-16Eq;
	Thu, 17 Dec 2026 10:01:49 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8Ip-0000000GLML-3Dd0
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 10:01:41 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so6026925e9.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 02:01:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501694; x=1798106494; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9WCfBqd0kcS3bI5Jk+ptlMdZqVs1efTS7+jG28WOTDQ=;
        b=EQtZxWYWEjyLi/KiFidU355knKOkwhhV7wFmhuu0ZY7kEaQRp0s8wOHudiAOPGk1Ei
         ZvRQdsvDOYbmr6R3pf6bzwM+kaUkHBavf3RYod8JH0X/Gd5T1ghms7+I6JaEkgPKIaMG
         iTDK2in1MhU5M066e7bmpv+clAVkcVPJn016DH++R9VvO9OF10L26sn15Iyek4eb4U0C
         OSLyfn/VtE5zz/A8lW6pyV/gAOaz8Mby8pLF3dpbd4eSXmc5KUKdvnagVkT5T7oO3p1v
         81KEnVxXg+cHN5jX63V174QydUyHzIaxQL/KwbpuDytiSWXEnYOgZFQBLBi9MojKv7Mz
         vUQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501694; x=1798106494;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9WCfBqd0kcS3bI5Jk+ptlMdZqVs1efTS7+jG28WOTDQ=;
        b=iIS6Ob+v11mObpjfv1zvX7jmjfwD/jnY4O4DWapF918fvF1SmonYcuwHOE4dPU/MqX
         yZrSaLeao9rpesZqPi+3uR8hGBfRWaLryy1dP8JsihF2XvTDuDbN2+w2DCbsm/phC8P6
         jVRA7m3N9WQGTB2nsIAZWAEZWYgsb/CRubXyc0AuE8pDtRlT47T5VpdUrTd0S7TMCmES
         /VBxDyy7W8o1GNUkQ78MQuuiuTO3biYb3+asRClgIjporKGlAgRYPiwIbEfhGh6bg0p5
         JGBf0DlpuqDVZrj6noMGVBZqgNPVyKdc2kCCV2B6morl8qODXPzgTCqb10FS3p0RFQpq
         ODMQ==
X-Forwarded-Encrypted: i=1; AL+hErET47oOoESDtA67yiglpUal5BheR3Wk43HTievo1wZpwQFL4A8BqRrQXhE73djqyb9Me8/f/YdmRHn7aMjPsIKq@lists.infradead.org
X-Gm-Message-State: AB4q+uHAmx+c2Dfzzi0lSKG7W0/l31JqYVi31xWV6tncS36MeIjbK9A+
	jb27c9O0yFg1BQL6A5vvLZXbimz6szxEzcgYfySpMY5PMJqProMvkXuv
X-Gm-Gg: AZFdTZdkMexAxTbgIDZFHvAEg51egYyc1iHKwscFz4zsmImpg6zT37AeMSADa4GzGJu
	C2WxfghpG8+v0+1c+5FFtfFo6nZPdakm2MHw9Fn+PI2JXVsRU4VgT2KzJeysPcZGtCiz34JRM3j
	OsRbuEX7mpssogGf5Do5DAlOgFlfpyy6MTZGwqZCPqZv+QFw2hpZzG6Clpy4wl1n4qYDtb0WMxx
	4vlPPJbOPjMpkNnTBjpU9C9yFUgtsUVwGAcjQVQP92EwFqVuKpSgcqI38KVVbw+nwj6qFI8DZHq
	DOzFS7JqTwPPEu4Ua1F8authJOk9zrWNiP2BPqkm3xw/N4XnRGMZ9Ti4tnBFBn2mQX7e08jYmAO
	FA1Py1TQQ1lghX07rsdtoz+vZFNGXZfOJqNfmhL6KLUBM5MW4sYHotK/UOpZE3IgGDE9OkKQ/s+
	5eribUnqHBLMFEVWzf1tiulPS560Ge0FKgc45eFSqqKB+3dt6m8evboXuVWwjsD6Xauu0jOnr96
	EgQjGVqB15V2f/rXLh6FF0n/xwSTRC4JEGOiFG+MgMzjEJJ5h0Rmb3y3L0LB0ZSFm+IV2tSdvNx
	xi+g9yVI8OtrRefU7AqtcCjpaOmYYk5KjXox83oolmRz52NfobJwtUf2VOAuJFNzAJce0T8g
X-Received: by 2002:a05:600c:4f45:b0:4bc:3209:9983 with SMTP id 5b1f17b1804b1-4bd9df46e2bmr23867065e9.3.1797501693673;
        Thu, 17 Dec 2026 02:01:33 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm194650395e9.0.2026.12.17.02.01.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:01:33 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 0/3] serial: 8250_dw: add the Allwinner D1 UART
Date: Thu, 17 Dec 2026 11:01:27 +0100
Message-ID: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_020136_936809_330D6221 
X-CRM114-Status: GOOD (  14.59  )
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

The UARTs of the Allwinner D1, D1s, T113 and R528 do not implement the
CPR register, so 8250_dw takes them for 16550A ports with a 16 byte
FIFO. Their real FIFO depth is 64 bytes on UART0 and 256 bytes on the
others.

Like on the A523, each UART reports its depth in the FIFO Clock Control
register. This series adds a D1 compatible and uses the A523 setup of
James' series [1] for it. The ports get their real FIFO depth and the
RX trigger thresholds that go with it. They stay in PIO, like on the
H616 and A523.

It applies on top of [1], which applies on tty-next with patches 1-5
of [2].

Patches 1 and 2 are for the tty tree, patch 3 for the sunxi tree.
Patch 3 needs the binding of patch 1, or dtbs_check warns.

[1] https://lore.kernel.org/r/20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com
[2] https://lore.kernel.org/r/20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com

Changes in v2:
- Read the FIFO depth from the FCC register, with the A523 setup of
  [1], instead of a fixed CPR value with a 64 byte FIFO for all UARTs
  [Chen-Yu Tsai, James Hilliard]
- Keep the ports in PIO: v1 turned on DMA, and the sun6i DMA driver
  does not report a paused RX transfer, so 8250 drops its data
  [Sashiko]

Angelo Compagnucci (3):
  dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1
  serial: 8250_dw: add the Allwinner D1 UART
  riscv: dts: allwinner: d1s-t113: Add UART compatible

 .../devicetree/bindings/serial/snps-dw-apb-uart.yaml |  1 +
 arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi    | 12 ++++++------
 drivers/tty/serial/8250/8250_dw.c                    |  1 +
 3 files changed, 8 insertions(+), 6 deletions(-)


base-commit: c9d71c8cb21b7b227b736b28cb318867e0474f79
prerequisite-patch-id: c1aa5ee913301e746afecb6ff3d083cd62f67351
prerequisite-patch-id: 99401a13f5c91a3e1a785eded1488c1d07248d3b
prerequisite-patch-id: 7b9f7e053253af698ded5f5a55435353ddfcb35d
prerequisite-patch-id: 70ea245e79607da155b6b6b7a61a56c3c3fbccee
prerequisite-patch-id: 636f59cd05673dee0810da9127177307b13fd48b
prerequisite-patch-id: 49d0798ea5d414c232b5e9d7dc437861d95d33e4
prerequisite-patch-id: b045b718508b28af65a4339576477ab4e5f494e6
prerequisite-patch-id: c3b9620f2b5058b29c89046443dc98c92bc9c60d
prerequisite-patch-id: 693455c616e4cb5955cb774302abfcd7d263b613
prerequisite-patch-id: efbfd5e01f6e18f4e5e5693e6857bbd239b56d79
prerequisite-patch-id: 5145c7bf195abe42d253921ccf99a2aee4f9faf6
prerequisite-patch-id: 4ca9b93d4030f1677683b281ca4272c2a4d9b4d1
prerequisite-patch-id: 604f65ba0efee20863d84e69485cae0d2c561c8f
prerequisite-patch-id: 463b5327388bc4304fea789b6d6dd2eeab841332
prerequisite-patch-id: 4496c7c796a3e559cae2c5d31554e4dc6b6f1fcf
prerequisite-patch-id: 79aae106d8b7512438d5916ee23982fbe79f2cac
prerequisite-patch-id: 5a2646c71b1d11f22a8f7759cc43a8cb75f8367c
prerequisite-patch-id: a69c14d72ec7a71e94f23f1910bbd0fcbfd9ac4e
-- 
2.53.0


