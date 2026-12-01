Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A0D7606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 19:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nwrIdSxm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LXeJj+9t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4+JoGBtrBvzEwfAzb8ZyvN/7i2lR+akeYYx8x5bZwk8=; b=nwrIdSxmFRgST7b0botq257ajH
	LT4EY20edoRU79JwiPlCvttP29pZCadGkk3mkid7LgaS5vpKtPg4TNkdVXXBEXYERYj1PWqbRwxDK
	k+qO9PD8K9QGijtekvcKicSn5Vzc7FI6vY2rg6f7ywalgin55GQkFKbya++u/MUQCsMv7Y6AL09CE
	oI4VbdTBmmQbCAE1EKSFhGBwQf9DNUn+P9V1wd71V08k+SisQNUXAgjgAN++kMDkSdtQb4QcBwgzd
	KvbrcLTdWioJLr8UIzLrhjJO07bEgYi0ECJM7+n4UQep2xPkH76M9GQMkzEiy5BCTEQ5FG/o+2HFj
	OPkCL7bw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTkZ-00000009FMn-34gM;
	Tue, 01 Dec 2026 19:42:51 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTkV-00000009FKl-3ahi
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 19:42:50 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso116722365e9.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 11:42:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796154166; x=1796758966; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4+JoGBtrBvzEwfAzb8ZyvN/7i2lR+akeYYx8x5bZwk8=;
        b=LXeJj+9teIUny6IYLq9bLXarvamtWdLCM3JAWzKmO7i/CeOJRQivArJPE9xAagW6NF
         5mCLzVRdDbmbL5KrVSXiKnLcpy1DTQao+YnAMLWiycjRCmxQRpmVeoC7mSL+oQy1kk7q
         1oC/x1nFtDv1L1XPfk61vLuLfOUIDGJLuJHRNMYIk3zxh8p7U0gdJBGwmdVr56UABE+x
         8S1e6oYboYFx/C2EaSn0LR933oLYJ74nRqGBqtfC1pGQhWt1jJfDFoGKZLjIBTIpsB36
         fAXGKLl1x8FgO+2MXsLN1MusqS7PrOa+JqMi50xPTsWiEI5lXw4YpFNim9UjC2+3db7u
         3wTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154166; x=1796758966;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4+JoGBtrBvzEwfAzb8ZyvN/7i2lR+akeYYx8x5bZwk8=;
        b=SIHRYQ2TY3qzaPk0VzcRCNhvQ4y1lr4Gspefk0cMXylfGCWn6JTJCtRuC57W0rJCQf
         a34V3xKZpOEGR9VsUiXHvj7A/p2OfUwfqUhX1EGFxBXCppjD+2n/7uTcTSyNA/fXg/hv
         2Urrgn5ZXIjPGR8JWJpLmXX6Zh5n8witqx18t1ojhZRq/GPZPhXzHIdv0D0XH4jYDVcM
         0+zjLRELo8uIaRLNGDxFGyyfXbgOTxFUDIq1McAJzPO13DEWTzEdjA5msOW5qk3KYM97
         G26G3IRQFUtE/4Td5l+V3vCUSzcbk3t+IEv34PgFs9GoRA6S2K7y4+LASkvoxCkscTYg
         AVaA==
X-Forwarded-Encrypted: i=1; AL+hErG9yJoGlnC/0PxIDHhgDDOAtIy9fFYkK/+ty+gY2FMrDrnWwowsTzLEsLjiY4zZ6gLVJ/dKTY5yqrVB64K4mrMn@lists.infradead.org
X-Gm-Message-State: APuU4Z/ImGNbmRbd7Z58axHvZtSX27N97FeLYblnpX10cUqgipd5ggOE
	kfBdDc1zqB5wmGRRUGutEMk+d9IKmVDiXV7Ziq2y1Wex7pFqG0rsOwUX
X-Gm-Gg: AZFdTZeUL/72oYVEPFUvHNRPjboGQLD2zkXB0Km0rtPaHXOZPlihjoDtg266KD2azxc
	JR6UK0GBrwdLhF3Hj4QE99iaylb48tYUW3j3QJeZn8gpKR1J3QXo6ar1Hc4o1kzTOzmoEdxWD07
	9VZMle/s37+7g7dcvduVcHCauAjDK9GkpJAaLtk345of6aRIa9s5lsQggTDMcjir7TrG9Upe3Tj
	qsubmV07qU/dZ2peKQgWjlUJaWQeVl3nYLU/joP30TGH0THzDOfZjVJQsBov9hVFienQmxqTLL/
	4IpxkdRg7cve+nTXtw3lyd/aeWE1T3nsYJOp77l3VF7/U99t8DvRBSPI3bFlCCNn3GRa9OyoAIa
	OZmhl/OyA4ti8kJTHRoA9X9a17C/0oCPfsj+j5O/6Eej8M5eRWzNSsDI0mX5BBJloFU3rWZ8Nfi
	5KTibptb/zP4S59Pdt8/+HMPt2mIqRPG3H6Q07ydaGPwfJFX4xSxJLDRxAkcGoUPIGe+DBSa1k/
	kcpSPzAtkhWMGkdE8yV+AC1gUrEC5Kc4Sfog+gT7flmtjUmUo6QSPc18ziu/H38l5QLTQSu6wf7
	bid9QLu/zrfdAOp9Oq6v5X5RCgZl2p5kkRPNxBr9I/tU19wgaGOcFFlB8ZcYlHDTYKyLz3uVwr6
	LT2hjg0NRVW+ZPB8=
X-Received: by 2002:a05:600c:1d09:b0:4bb:6fd3:5ac0 with SMTP id 5b1f17b1804b1-4bb88816c7emr831173135e9.28.1796154165714;
        Tue, 01 Dec 2026 11:42:45 -0800 (PST)
Received: from zeus.unificl3slsbnxe8mz.com (212.71.14.70.adsl.dyn.edpnet.net. [212.71.14.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865b1sm1056160715e9.5.2026.12.01.11.42.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:42:45 -0800 (PST)
From: Sander Speetjens <sander.speetjens@gmail.com>
Subject: [PATCH v7 0/3] hwmon: add Raspberry Pi 5 PMIC driver
Date: Tue, 01 Dec 2026 20:40:50 +0100
Message-Id: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33QzXLCIBAA4FfJcBazQADJqe/R6YGfTWRqEgto7
 Ti+eyfxUJt2vMEu3/5wJRlTxEza6koSnmOO00jaSm8q4vd27JHGQNqKcOCKMabp/nOYRhqsAcO
 otojWq7DDbkc2FTkm7OJlKff6dr8n/DjFHMs9SJzNSEtCbKt9Kcfc1nUfy/Yd04iH7ZT6+nhyd
 fZDfYjj6VLfE/ObesRLuUfpfNz2sVSDzQXT3Hop7KdhiKWtdJAMnTWhszoIsM46cFpKDWg6rUA
 KpbCRjsxD7mMuU/pavuDMlin/3/bMKKOdlB3YznhlxUs/2HjY+mlYCp35IzYrzCnQoLziDdfcG
 lxj8QwLCpRJIxUIGbSTa9w8ww0FCkGhaKQXSqk1lg+YqxWWM/ZCanDWMPFnZ/WDObAVVhSoQNi
 BbNDC78632+0bGzCHZX4CAAA=
X-Change-ID: 20261117-hwmon-da9091-7aeeac6d8ef8
To: Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Stefan Wahren <wahrenst@gmx.net>, Guenter Roeck <linux@roeck-us.net>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org, 
 linux-doc@vger.kernel.org, Peter Robinson <pbrobinson@gmail.com>, 
 Sander Speetjens <sander.speetjens@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3200;
 i=sander.speetjens@gmail.com; h=from:subject:message-id;
 bh=hzWYE2bRuF1QvSnDOKMMV7D0p3KBb7oaG+U4lJeyGfw=;
 b=owEBbQKS/ZANAwAKAXjNeEUMBchnAcsmYgBrDyMoQGqZp6QB+6Qwzz6uctpFa8DHN12HRkL4N
 zmDYg7RLk2JAjMEAAEKAB0WIQRWUkqLABoRw+7JUQF4zXhFDAXIZwUCaw8jKAAKCRB4zXhFDAXI
 Zx+qD/9DQQGGA3LnZ8ATHR+gDwS2kvYoNmuYQZmV4BIEEybVW98sMZu24ZoN3UE1uQb6AA1eBhD
 7W0NbmjkBDCFJtBm4ZbsVYJvVPKLG9IZMR4JXTGLvu3EMZpm1Mg3fX70X/5AlXxfbBLbyMFQz2E
 j8T9dvMvsgUFkDoh6CO5Y3ehOaGkfIqOvFxK+CRjJ5vXcvxSkVJmCbARdainV7wQOE9cawhlDFv
 EhYiT0t7Y8yWVwJVtkogfKJjTszaaY/e/Ir8LiEIXmi7TotnTZhjve5Zi1XHBoZiZTDTrtZnYda
 8UZXJUKlt/XpspktwmpZ88jxm3AlDnHDbX0xI3Z63uFaeNJv2hkBXKYLl1DhLPDL8HdAm/b1Cul
 9B0kdIS3P/5FedXx5OFYOazP9G2gkXspUrpMPw/CD4CiuYnqgGBd02pFGP8CRT6+Zlrxun4HcNb
 c23rG6HdjPL6UUQS4982/Fav0fTLJg7G2lp1+RWgQyQS95kv4vN7xdRu/KnGuCbIkCLMUnNW2hy
 G8Q2IP1sd2m+Md6F62tVlDy+SWk4VZWCqa1Ki1o6cINJut3+gz1umoaNBwh8MJMbsDFKuf8WBzI
 nkEnaTCHp/hETKGy6lE5ESUz4f8+u1rBerDUz8i6h1hjM7qJ+eIJ3NP4pg530HZrin8mor/HFSF
 POqxUtx2CeUTq/w==
X-Developer-Key: i=sander.speetjens@gmail.com; a=openpgp;
 fpr=56524A8B001A11C3EEC9510178CD78450C05C867
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_114247_951231_9873CE62 
X-CRM114-Status: GOOD (  17.70  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch adds an hwmon driver for the PMIC used on the
Raspberry Pi 5.

The PMIC exposes a set of voltage, current and temperature sensors.
Access is only available through the VideoCore firmware mailbox
interface; there is no direct register access from the ARM side.

A structured property tag (0x0003009f) was recently added to the
firmware. It returns the ADC values in binary form (index + length +
array of values), which is much cleaner for a kernel driver than
parsing the text output of the existing gencmd interface.

The driver follows the same instantiation pattern as the Raspberry Pi 5
RTC driver: the raspberrypi-firmware driver creates a platform device
at runtime, and this driver binds to it. All channels are read in a
single mailbox call and a short refresh-on-read cache is used.

The sensors are exposed through the standard hwmon sysfs interface so
tools such as `sensors`, collectd and node-exporter work without
modification.

Dependencies:
- Raspberry Pi firmware that implements property 0x0003009f
- CONFIG_RASPBERRYPI_FIRMWARE

Tested on a Raspberry Pi 5 with recent firmware.

Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
---
Changes in v7:
- Fix check in firmware
- Remove initial error log in probe 
- Link to v6: https://lore.kernel.org/r/20261201-hwmon-da9091-v6-0-3e08054ea066@gmail.com

Changes in v6:
- Add a check before registering the driver
- Log mismatched msg len once
- Remove goto
- Add a log for the initial mbox call
- Link to v5: https://lore.kernel.org/r/20261126-hwmon-da9091-v5-0-0c3570ba9133@gmail.com

Changes in v5:
- Split include into a separate patch 
- Move the firmware registration before the driver
- Link to v4: https://lore.kernel.org/r/20261119-hwmon-da9091-v4-0-0d6e345c3666@gmail.com

Changes in v4:
- Fix sashiko reported bug 
- Link to v3: https://lore.kernel.org/r/20261119-hwmon-da9091-v3-0-15956035d7b5@gmail.com

Changes in v3:
- Fix sashiko reported bugs
- Link to v2: https://lore.kernel.org/r/20261119-hwmon-da9091-v2-0-d6c624272a9e@gmail.com

Changes in v2:
- Add documenation
- Split firmware in a separate patch
- Remove DA9091 mention
- Remove extra lock
- Use 64-bit jiffies
- Remove lookup function
- Link to v1: https://lore.kernel.org/r/20261117-hwmon-da9091-v1-1-f55f0af9c6a3@gmail.com

---
Sander Speetjens (3):
      soc: bcm2835: raspberrypi-firmware: Add PMIC ADC property tag
      firmware: raspberrypi: Register PMIC hwmon driver on Pi 5
      hwmon: add Raspberry Pi PMIC driver

 Documentation/hwmon/index.rst                  |   1 +
 Documentation/hwmon/raspberrypi-pmic-hwmon.rst |  49 ++++
 drivers/firmware/raspberrypi.c                 |  28 +++
 drivers/hwmon/Kconfig                          |  11 +
 drivers/hwmon/Makefile                         |   1 +
 drivers/hwmon/raspberrypi-pmic-hwmon.c         | 298 +++++++++++++++++++++++++
 include/soc/bcm2835/raspberrypi-firmware.h     |   1 +
 7 files changed, 389 insertions(+)
---
base-commit: 7d51eba9dfa7d30abab0b75570e9f7605366e45b
change-id: 20261117-hwmon-da9091-7aeeac6d8ef8

Best regards,
-- 
Sander Speetjens <sander.speetjens@gmail.com>


