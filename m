Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA138606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 07:01:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sQwliqdv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GgJFOSLi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=G/d9RSyk2IPiz6PlCrW16ZMr3cbaaPnSpg8XtJ0AhV0=; b=sQwliqdvQHsHf4MSFBroL9fx8k
	pfb9cnNyji49gmZrLKw3+mhRiqyBNYi7Paj1b0f8cvPse+AKncHjS6AI2OPBVL5PuXbWLu/htS1GD
	+Uhp59iTmBwgq6MlCpiFF2cQoluK3NmQYZnTidvgKz7xfcBG7EPUQdQLYhzTPZfC2F43SmMN0A7rE
	UbQfVFisyaRcNpfkJPrh/a2+D0JtiTR7+lZAZLMyYs9cZ+ZjoM2vctmjWoileeoaHVkU++OX2A94s
	VzAJFpY6d9VnebyuCfVXSg01oXkbbSXDSE2hsEHTBrQnM9pd9S9eSgoWpP+gvM0/4Mz+8m/9bdRbr
	lToI08vQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiRCc-00000003V3u-0tLq;
	Tue, 29 Dec 2026 07:00:58 +0000
Received: from mail-dl1-x1233.google.com ([2607:f8b0:4864:20::1233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiRCZ-00000003V37-0y0W
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 07:00:56 +0000
Received: by mail-dl1-x1233.google.com with SMTP id a92af1059eb24-1b546061d58so7411547c88.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 23:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798527654; x=1799132454; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G/d9RSyk2IPiz6PlCrW16ZMr3cbaaPnSpg8XtJ0AhV0=;
        b=GgJFOSLiEu2mnm2/lBirPuHbaRV2RO7dRUcwariqcTrpgL8EfVbInxqsEeKOt/n45P
         E6H+4X61T7JTWKCMFHzaIldO6u/oAXEWyBhV6Bi1uNqQ6a4WUgqZlRv9vVjvnOAX68DK
         IUp3zaEryr+ap3FwZvmownt76ZYoMW1R+AT9lfyEsgCRdvKS32ygqJ1DVVDqH0oL0/xe
         +zTOauMdyPcjq2mZzlRqlVT4IWh4CyJM6U5LcL8EmzGiKEDyqbXppAGnDnrPzDNhjTo6
         2PLxV60XOtgIt5qjg+odzC/zysO+D07D0S4K13MISCYZCsMBmbzrbinQSw+thY68rTHe
         gD2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798527654; x=1799132454;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G/d9RSyk2IPiz6PlCrW16ZMr3cbaaPnSpg8XtJ0AhV0=;
        b=Lwb/+Ij/FvXKYbaJ2QqQukVAdbqObfMYV9fs9xwtNWNIryhhs3ORA2yIAelrAc02B4
         D21oYAAjQv1ce6d+Oga8X9Ot3NUR8sSbrCmxSXnBiIbC+rdJVHoPl+Qxkl3MSEjBMMkq
         93nvMyqYBPmi1HILXvh6KGvFwFrb/ta3hLf/hGbZm0ti5xJKMDmx3AaYM8120hsX+hT4
         zJiBbpUjtzfKFsbT3eRAKui2uahEnjcJF17CgQ8bBwKP1YnX/OxgKbrvNuUArFX0Civh
         qEqQrkDFXQcr6cMYclDa6mZYhRmoma1xXKVkP94DzLoX8U/pydT911losp3w/DwiRwCb
         zWJA==
X-Forwarded-Encrypted: i=1; AL+hErFq7bgWehPzt4jw53Ko+4VvqQxe7ek9jZIBLhgiBmiJtBgZ7jog4b4UQkCTovmK/jg584V0NsB96jDd1waCzNHf@lists.infradead.org
X-Gm-Message-State: AB4q+uGG9yWOYVMtUCsWDDq4023ojVSRWHNk6mUqwjRzrG7uXi1Ds8VZ
	OSxe54bM6THSqdtV0G7Tj3vp/2HyYceNpH2vgGRKQQRl4KdCh2WTfhpA
X-Gm-Gg: AZFdTZeDQ8KzzMXRWuynC6KxBROkXHuNvhkK4LbBQfMlK2q2qUAMmu9oAdoVZTY5Pkd
	4UEuXYa+BNBUP7eWJAZk5lJmSzCA2yDKZBay94nFT73UwkwTVHY4K2MVrHrEa71PCvJq19Ymj8T
	31qfTMPsFG4/SQn2Y4WDR7tJy6pvNko1ON8Fpf6w2sUjfSq3uI44wO41SaaxhgCV4Npd0TLgBjq
	BYIFMIxf3XfFlIxLzH/M3hQtVkpdJC51HJONuJe4i4bScCb3AVV8tcuxjYENvtuflXtb0cEazKs
	5Oymek6yNkCZrZP2WQosQWw7ZDU6eNfYBvhFQSCv50hzBn6soJUrskyq+VJkNWLQw2vm1XEPQKB
	WyjhVrhqZlVSCaGbR5EMNsKXdpqR8Jhb8NX6sHsPszkyRKJ5+IpYpYfNMhu6StDkWf3vj/XRy1s
	GuKHi8Y/79zFgCWJF3q1YAcs5f1YKTCPQ4bUn+uNwEYCQ3v5WqRh3Lt8d2dcslVlLGZ54Pn38rR
	DlHR8AEYX9TORQZ0N0Ha/5nBtTnBpgJCwFs4RQSSzfA5dyu90kBAxCiZLx91i2wXl9lAcs0Gm50
	BX+4ncGYENzpAGiMCs3SMrBkTdIMd2/rAPpBI28u99Nu/IO7dFFSRcywnZL/aD7SGeYH
X-Received: by 2002:a05:7023:c9c8:20b0:1c6:3104:b9df with SMTP id a92af1059eb24-1c9b94db263mr22009562c88.27.1798527653847;
        Mon, 28 Dec 2026 23:00:53 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm95240158c88.10.2026.12.28.23.00.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:00:53 -0800 (PST)
From: Yaozhong Li <yaozhonguwl@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joseph Chen <chenjh@rock-chips.com>,
	Chris Zhong <zyw@rock-chips.com>,
	Zhang Qing <zhangqing@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kever Yang <kever.yang@rock-chips.com>
Subject: [PATCH v8 0/3] Fix poweroff restarting the board on Firefly-RK3399
Date: Tue, 29 Dec 2026 15:00:22 +0800
Message-ID: <20261229070025.647-1-yaozhonguwl@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_230055_274207_BE2F2EF5 
X-CRM114-Status: GOOD (  13.53  )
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Firefly-RK3399, power-off can bring the board straight back up.
Release the board's power-hold lines in a sleepable power-off
prepare handler before the final RK808 shutdown write.

Changes since v7
----------------

Sashiko pointed out that v7 could leave GPIO1_B5 asserted when
pwm-backlight never binds. The Firefly-RK3399 rev. 1.0 schematic [1]
labels B5 as PWR_HOLD, A1 as BL_EN and D0 as CPU_DET. B5 feeds the
power-enable circuit. D0 goes to the board MCU.

Patch 3 moves the backlight enable to A1. The PMIC owns D0 and B5
and releases them in that order, followed by one 200 ms delay.
This follows the BSP sequence. The minimum delay has not been
measured. Patch 2 is unchanged from v7.

Patch 1 now limits power-hold-delay-ms to a single value for the
whole sequence. The driver reads only one value. The v7 schema
also accepted arrays such as <200 50>.

Testing
-------

On the board I used a 7.4-rc3 kernel with the same RK8xx changes and
the installed Armbian DTB with only two properties changed. I moved
backlight enable to A1 and added B5 after D0 in power-hold-gpios.

I booted twice with DC connected and USB Type-C unplugged. With
pwm_backlight_driver_init blacklisted, pwm-backlight did not register.
In the other run it bound and owned A1, which read low. No panel was
attached. In both runs RK808 was bound and D0 and B5 were high outputs
owned by power-hold at 2, 10 and 20 seconds after init started.

Both runs logged the power-off request at 20 seconds. The work LED
stayed off and no spontaneous restart was observed before manually
cycling DC. The LED driver can turn the LED off before the PMIC
callbacks. I did not measure the rails or capture the final shutdown
over UART.

A separate run with the candidate DTB produced no usable samples.
The installed tree differs in its CPU regulator settings [2] and
SD supplies. I have not isolated the cause.

On arm64 QEMU virt, I tested the RK8xx and pwm-backlight drivers
with simulated GPIO, PWM and I2C providers. I used the GPIO and
delay properties from the compiled Firefly DTBs, with B5 initially
high. With pwm-backlight disabled or its probe deferred, v7 left B5
high at the simulated RK808 shutdown write.

With v8, D0 went low before B5 with the backlight driver disabled,
deferred or bound. Both GPIO writes ran with IRQs enabled. In nine
runs the interval from the B5 write to a lower priority prepare
handler was 203-216 ms in guest time. The final transfer used the
I2C adapter's atomic path with IRQs disabled.

On ec4bfec84a86 I built an arm64 Image with CONFIG_DEBUG_ATOMIC_SLEEP
enabled and the Firefly DTB. I also compiled the RK8xx core, I2C,
SPI and PWM backlight objects with W=1. The binding examples and
targeted checks on the Firefly DTB passed. For all seven bindings,
the new constraint rejects two delay values and accepts a single
value. A full check of the Firefly DTB reported the same USB2 PHY
diagnostics as the unmodified tree.

Claude Code and OpenAI Codex assisted with the schematic review,
patches, commit messages and test tooling.

[1] https://github.com/armbian/armbian.github.io/blob/main/board-schematics/firefly-rk3399.pdf
[2] https://lore.kernel.org/all/20261211-rk3399-firefly-vdd-cpu-b-v1-1-1e2a3b277fa3@baylibre.com/
v7 discussion at https://lore.kernel.org/all/20261217041427.926-1-yaozhonguwl@gmail.com/

base-commit: 65e4fd942f72a9dba0e4e257290c4fa1aa756854

