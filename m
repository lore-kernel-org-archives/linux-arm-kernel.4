Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15971606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 07:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e5TIlkyS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j0y6nGg5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NIBukxOebQYAlHh5/x8PRhEIosu5TprHLA9IO5jhZVM=; b=e5TIlkySU2agM8Z40+//yNeRKU
	iKPPcN4qgny9kpzWP9/W+vQKCrt79kOLOXYCDrE8c7gNd7D3/rfXKktE8dGfWj+bd27uowda4UxI5
	1n/zes4OpMqwysryFsxh9eXTjtFf8ToGPAhCi+8zth5MZpFL0eiQd/0KqAEYVjLQIzG4eaPkwkiB4
	O9XlmwbB9xNjuLT8oxDBK4438rGYOiQ83TOBqJfvlVKZSXgfuggdS1gtl3qSZok8xgDJLO7xSrmK2
	/ei0e6xLedfZzWfQ5CLT8Sw4Uv6JAiDpa4SzSzXuKDbhWlBCRdWoDZJ2xPmWxKExWFwJ/bJrRUiQb
	BzZVWchw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjXU2-00000000yEK-1I7l;
	Fri, 01 Jan 2027 07:55:30 +0000
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjXTz-00000000yDf-1RhK
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 07:55:28 +0000
Received: by mail-lj1-x236.google.com with SMTP id 38308e7fff4ca-3c48b25e077so61174591fa.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 23:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790125; x=1799394925; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NIBukxOebQYAlHh5/x8PRhEIosu5TprHLA9IO5jhZVM=;
        b=j0y6nGg54ufvv7rUbW7tdvzSHcKVcOK7bIDC7tzGJH2eCS9YpW4YF/AnYPXFdjghxd
         wcWsWoiLfLvwLBJIIrzEZkqcYKGuPjBGNLtkRCg+1oKwvjWFEiCXbmpuu7JDprK3wcd1
         /8wrE1wz33lOELaeWxvswfVZS7hnHC3ffXT1MHXHKWYyN31Cve1zEBEVOpSg3fZm0bBJ
         4dbiBQ3V3BsiK10hy9AP2fy8fSj1LGlAGS9+/oxvHZiVQ2pmbJez3AWLWw3i5Lmti1YK
         EtzEhOtuKIJ0Niu7Cd68QSkXLyTQgtgVzu2MEUcblwoLIJeZWE8jdAb7/qB2CilBaCXL
         VeBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790125; x=1799394925;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NIBukxOebQYAlHh5/x8PRhEIosu5TprHLA9IO5jhZVM=;
        b=kxO0QPHB7c3ddicZFE1U6Kzi3gfUA1/R27oJT/ITVtysuI5htqYxEtNxTGdKJBxzjc
         aNnyB0QyIid8jrSFRSTPVfL2u0uwX6gjDt7vU/MIHJU5vYbruscLOaMkV/VZb9LZ1csb
         8Te7xE3uxfUceHQyxsABx255lmF5eGgo8CibcsXK+jCnimMepJ0XsKgcT+KF/Ny0RHd2
         3OYCzpdFvq8VkfYBhToTr4oq9RKUhk7sIqvSq8rGE1J+AxeVvRKs8vs/lVORXQoWr8MZ
         UaptSg4p3VKEary2VAnw/tHTofxpzZze+aKX1wl7RLJ+sO0h16FGAZKFWTPgvi/BW1lB
         JNZw==
X-Forwarded-Encrypted: i=1; AL+hErESXV3LUPRgCje6mWZnlw3BK2TaxHaukY87qExcnKwYOThndi4lpnd6uf7AhyNxu+/eJki85OWM1Y3sQv+MB3md@lists.infradead.org
X-Gm-Message-State: AB4q+uGVqMY1OgjV4PRRNe2vxFdgjcAIjh2BoSWABg9kOgY8ewgzUdOC
	rMOFLJlOlTfI6Eljlx9OEItZaZ6R8HijJ4yQ5ZCCeMaT2DmbFBDkRad+
X-Gm-Gg: AZFdTZdakgfY1pyATpJdST8HZxhBQAYQSHHYbqrzuvqASwMlITJsGpBEZCLw/1LRbZm
	R+hjuSnQVhL8+epKYkryhj/jQ0Kb87TlpbYgBxF/GpzgJDBVAhnnG1G6HT8s018yIq+wz+abzIg
	LxxdiiI4LEqvQPExvQOpI54qMKdnef+8pBErLt/KuuJnjNe3B1yIZ8d8VFVsn7Ttdyrn7/vhfwD
	9PXBJrqhKW8v0d8GsGwW0R2ybWJuEn/TaAl23LWKeo0MWfl6rCxjo5hmmElwCaY6vn7ZpTPLDtT
	Y5n0U7Lg5lVx1O0GvmAPjUOtwewKZ6L03vQXBk/o3tfy0U9Hi498wANceBNnEBLQgxUqqVnDSLW
	8JsZmP+9O/o4mxRCyocRMpQa2Pbo2vIcajBWCpaLG5zbdUfryl6p67HRJqhkJxpreDXX4tBEtRB
	zbptVLB1bMdfJGMMBopTHCdbfiIXXeQhW1EyI32eobB2qh+BZw8cBdbkU+kvEQT6hpYPDEQIaP/
	P8GwwzaVUm+L5/wLh1TgRUbXtIMMEpJXqqHX7hw7w+XYHiRcieFwqLqYpYXrRgh0K9f8eXYVUPK
	k/EDGjx9/SNvEAc1cund4iW6Q8E9lsKXiozJydNpoun8NobX4Rpch978TMyXeCRKIN6g1Gz36Q=
	=
X-Received: by 2002:a2e:bea5:0:b0:3c5:42c0:101a with SMTP id 38308e7fff4ca-3c542c011a6mr58488701fa.12.1798790124827;
        Thu, 31 Dec 2026 23:55:24 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:55:24 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Haibo Chen <haibo.chen@nxp.com>,
	Cai Huoqing <cai.huoqing@linux.dev>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	linux-iio@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 0/2] iio: adc: handle failed runtime resume in NXP ADC drivers
Date: Fri,  1 Jan 2027 11:45:53 +0400
Message-Id: <20270101074555.110-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_235527_398963_7F33D726 
X-CRM114-Status: UNSURE (   5.83  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A failed runtime resume can leave the i.MX93 and i.MX8QXP ADC drivers
accessing registers before resume completes. The patches stop those
reads, fix remove cleanup and enable runtime PM before IIO registration.

AI helped review and draft the changes. QEMU injected resume errors and
an IIO registration error at the call boundary; no ADC or SCU/SCMI
firmware was emulated.
---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7


