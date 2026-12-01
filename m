Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C76EF606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 16:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pq6NUywK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GA3t/si9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=OYKrYmmWh/u7fNY32kPDWqe9RVRTzSeVsi06FJ4AiuQ=; b=pq6NUywKubPAKxkabQ10ey0WOR
	T4pmjNhJZXWpCEDwlx50xhyMVjaA20TsaF5q9Iul8682auJ6bJyRGrrM8VCRJb9vJYCVxqWlaa5vl
	t9s+OYEDib+dtJjxzQnMLjVkDfCr+lDitJtgDL46GUatpOlrpQcaXwdDMr7Qf6pdI05m7JBp+xTp1
	3VlB7zN3pcL2qXhTl9M+vu5UFJ7JdGuVuv3ph8t/s7/frtJYcuqlRAz+S9YinQ0d2T1fdSaYm0TGa
	/QZjXvV2S75hVQuu1a7bakebhKwnRQuYvLdjhC7RKatSUXNADRTm7PNkRWWRWVN6OKgRNHHoYhjEJ
	erkpMa1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOFO-00000008JpO-3Acf;
	Tue, 01 Dec 2026 13:50:19 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOFL-00000008Jma-1lkF
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 13:50:16 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so102419265e9.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 05:50:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133012; x=1796737812; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OYKrYmmWh/u7fNY32kPDWqe9RVRTzSeVsi06FJ4AiuQ=;
        b=GA3t/si9zylPLQoWZGEXgxBuswwBxrLp/Prdofewe/Rmowh3SYziJHVwgUz3tOxLfO
         WvZ7+BjYyXp1PkQNgzKlqy3pehEJ7QpjxTpZ7k5fCeBC9loLAuIH8gcfia8Wayt7jRMY
         mJeJQotGB9f3AH6i8gW6a/f6LwH99wcTdkijnfT5cKxFo6MDqkBle3YgdH3JTGxw9eQX
         E3zzYacGQZkB4H8zZUs1PYNkDntISvkcwd7ZGOU97Ec11PXxnkGtR/ABWyBVnZBq0UM+
         OahDkzjp1T3Sg4nNgCWZgsX1TLFWOHRPMy4XoN/BwoQRHPTvFCq2HgStVh7iihDTMrEG
         8Iow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133012; x=1796737812;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OYKrYmmWh/u7fNY32kPDWqe9RVRTzSeVsi06FJ4AiuQ=;
        b=WTwdCnh8KXej4CL/idWlq7EFoR736EqNvgFsMFmDrVvJjo/+cQ+Sv0dzCS515Njbcy
         KyjvA47BdwP1AWJu6XEwkS1f+Abmn0IdFbTNxV6NKJzTGhvmtgLl/zlVYT+7mLQPcJFD
         JZhuNGDXWH5JyLA3PkqrO01Xq/3P/V2S5ve/3PqnogKq2TulR3a4ud0tNbJMaGJVwRbn
         PZF6DTpuMkntpt2k7+tK2EiVWveHrkw5hicrJ2s52PWKCYkiLXYd8CBsDmZP4eIoKAS8
         kVs6+qQ5PidUTt48X4jRhAE0imaevp0JxWrCrmsexdI4rBrH6C9Dn3GIQiFoy/NO8PXv
         8v/g==
X-Forwarded-Encrypted: i=1; AL+hErH6o4e7+YBOnXTlxoraDMuerN0nWIm/Kc/otgTA3pq+nBGw4LmcYrGg9qlB4Y1iIQItPqDiIxGoBLdtcb+EJPB9@lists.infradead.org
X-Gm-Message-State: APuU4Z+7IMiQ0w9jxUkFvzi3866T8Qi6FuDspS36/QI6k71OrGXmlpX/
	8jsSFS6Wk6FBov/Z0bKSOTrhFJiu1Nvxh7TG7BxrbMPIoVONzc+BW7OZ
X-Gm-Gg: AZFdTZdtsj8vIixEkx5nxkTPR4U4NI59mwylB5IRbtI3sjNHBfIlYCN8QW8ZRiVAAXw
	Hw2IziXQwbQ1/v/sbhgEZMssAm2w0oq6UIiWKt2MyyQRXCGR2npRQQY04uHU2sCizQY7+ObGL5Y
	wlrvd0FofJEOLpz5h1kGm5jfQQFGA90dIwXyd/CwDvsMiBobeDnKMQ7MiVR2QrCRJW8IkflQj1P
	Lcon1nDx1HHhDI8P37wUrRV8FZgDwZTKGKcJ8Y9TPpKX6IEupJNumnUyu08eeDaDk28Atq+5Faf
	vfW6k6/o2p7uVxqmvVhdT78Rp+uQjoHZzOIAIcvg+kTEImd1FE7INEKtOLKwT82XfB1UGEZTgJV
	Wmf7q1nrhl7KOa4gZsJEmIKg/MwAQQezzPLSCXIioTpOfKHuHnqa66dbr1GrMP5yYdK7AhtQ1ja
	TUkNbeo4DA5xNWUExlfsEUrfK4Y4VFzH3hsgkUZYs7Ewnbf8n9rXOmWZWKH5Kko2sBtOfcgcGDv
	20RkODAtxnVqo1p8NtmJy9bmohwgL0cFyKXfLhqass69x5LGTf/tQBYCvlJDpimgC+HFm3U4CuJ
	s5+1USOidvk+69xBrn78kSZcQLUPNiU3oYoeDZAjA1y7p9RFMd7dVEmjSsyKkLva5ThqLjg2G4A
	mGQN+9ptUPIzL0vXD1AlXJcxIRRxqrpVEoqPHKA==
X-Received: by 2002:a05:600c:530f:b0:4ba:6d8:dfad with SMTP id 5b1f17b1804b1-4bb88811eecmr698148725e9.14.1796133012120;
        Tue, 01 Dec 2026 05:50:12 -0800 (PST)
Received: from zeus.unificl3slsbnxe8mz.com (212.71.14.70.adsl.dyn.edpnet.net. [212.71.14.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8533579csm861351085e9.2.2026.12.01.05.50.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:50:11 -0800 (PST)
From: Sander Speetjens <sander.speetjens@gmail.com>
Subject: [PATCH v6 0/3] hwmon: add Raspberry Pi 5 PMIC driver
Date: Tue, 01 Dec 2026 14:49:41 +0100
Message-Id: <20261201-hwmon-da9091-v6-0-3e08054ea066@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33QS27DIBAG4Ksg1sHmYSB41XtUXfAYO6ixnQJxU
 0W5e2V7k1pVdjDw/cxwxxlShIxbdMcJ5pjjNOIWqQPC/mTHHkgMuEWYU64YY5qcvodpJMEaahj
 RFsB6FY7QHfEB4UuCLt7WuPePbZ/g6xpzLFsRO5uBlATQolMpl9zWdR9L9QlphHM1pb6+XF2d/
 VCf43i91dvBcqce4Va2KlmWVR8LGmwukJan12A/DUMsLdJBMnDWhM7qIKh11lGnpdQUTKcVlUI
 paKTDS5OnmMuUftYvmNna5f/Tzoww0knZUdsZr6x46wcbz5WfhjVo5s/Y7DAnlATlFW+45tbAH
 otXWBBKmDRSUSGDdnKPm1e4IZTQoEA00gul1B7LJ8zVDssFeyE1ddYw8Wfmx+PxC6I8O9xBAgA
 A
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3028;
 i=sander.speetjens@gmail.com; h=from:subject:message-id;
 bh=oO708dWNzygNA42uRG4ZcNchhtfASw7+nbyfYSJAhK0=;
 b=owEBbQKS/ZANAwAKAXjNeEUMBchnAcsmYgBrDtCTW5dbCfs4ltJqWuZDWQ5dNt5dSqSMig5iP
 dabSjV8NUmJAjMEAAEKAB0WIQRWUkqLABoRw+7JUQF4zXhFDAXIZwUCaw7QkwAKCRB4zXhFDAXI
 Z+OZD/4i8HhJMye5Kw0U19KOKHZhcikAAg1jadw8K0+8Woz+lZzQukopXMsze5hV5TUZ6ZrXydz
 xWCrf2tyP12rtd5TtLkgtaXsN+CGGBeVvf+POGtQZSKWT1OSLesr68zDnaagAnPWLGoA0OL/vfg
 JCNtV+IEOjAeQ4QraeOv059cq7cDgtJBJLFr0bBuSUXVqNCw078R9SREkLAIQZdg/vD+bfe7ToM
 gXIxM+zsEMnvvAIrvU06U7Ie6V2u4o2C1/a0BN2BjAz8m5WnL9UStM9/GXaNUWBPyx7ksgysBR0
 dZZWbkI6el1/PSQ2bh7839u4sl3Wb6k8guJwI2SnRACFfkPJMOFD+ozbnXA/32cJaVHUVfjef2U
 1l15rAnnSb7RKkSoijv4GmZcApSSl2dmcvieR0McMpszFdIP4a4eBJzSbl0cEYetgKYrNFnhj/g
 +9ax0PH9mzEi9AosybgMPAJr56lygUoAg9KaBeBbMFBeF4AwGVduiufVTFZFnqG/jECvcAdHwVJ
 0LeKmkzW/evPkgEFddtMbu+RAnm/uf3iexj753JKCGAoMnj7HquvPl3feJhCTAdQ1LljumxSLi1
 LQHBdugJoX8K21OZTSPmEH7LdWcX6v3Luvtab43UjBX2Fr//9k8zgIg05e9uZ+4k1cml/8yYb20
 DxXX5dS2lDidtcw==
X-Developer-Key: i=sander.speetjens@gmail.com; a=openpgp;
 fpr=56524A8B001A11C3EEC9510178CD78450C05C867
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_055015_501604_74429AB0 
X-CRM114-Status: GOOD (  17.59  )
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
 drivers/hwmon/raspberrypi-pmic-hwmon.c         | 300 +++++++++++++++++++++++++
 include/soc/bcm2835/raspberrypi-firmware.h     |   1 +
 7 files changed, 391 insertions(+)
---
base-commit: 7d51eba9dfa7d30abab0b75570e9f7605366e45b
change-id: 20261117-hwmon-da9091-7aeeac6d8ef8

Best regards,
-- 
Sander Speetjens <sander.speetjens@gmail.com>


