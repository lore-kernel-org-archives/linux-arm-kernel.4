Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC6A606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 10:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oBHTSBjl;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=ZVvgSK4n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hBFt9mfV16Uu6IuiPUypJctEQ8EIggGcdrOpxtQdGgI=; b=oBHTSBjltMIv1vjd3oQmxId4zC
	0I+wvr1Ig3oWvRhqX72YzOcTMECRO+nVR9G+WXdn5u/PTZ92SGz6AbEIPTb68yNK9IKkFiVkN/yk8
	Le2TwxttgQCSGGfkIEHy/4X7PFdiuuJbFt6nxVLhHH+7gEWU/bIhwGtG8y7pB1gGIhjMFkmwMRctn
	9iaxwltKYApu+0Yhn3uoju8rSFs/Xcn5z2+oEITgj4i5Q4neU/3RGq9hRQSXp+zKg+GO09ODZ2Qdv
	H6ULMLscyGk79Q4NPixtg9RoVMJqngO2gp634iHgEoNZNZE7tIcVnkCMpgdy1vRxlvYFWy6u2u6Bg
	YlZMDPwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe96h-0000000GTT1-10fQ;
	Thu, 17 Dec 2026 10:53:07 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe96a-0000000GTRk-2c3F
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 10:53:06 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so4521185e9.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 02:53:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797504779; x=1798109579; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hBFt9mfV16Uu6IuiPUypJctEQ8EIggGcdrOpxtQdGgI=;
        b=ZVvgSK4n6UvW1o93JQLIrANFbyFMUOsfgssmmnE4od1Umak5vNz1UmSjnm/bq71Jia
         z57BjuCPaG8EE0FoU+/iGmV2astmo5Yx6wHueFkkaYwq9I9HPSUgb03ibWo4KPDW0/WV
         SwDp8ywktajMY5zO4zu0Aqz2z+q6JHx0GtObhVqFzp6A4qr2v2gXqkSef9dAWlrxESLX
         1RX04QFQAg9Zlh1PtDHZTE3eQ2XjbNueZZ3NIRycHYO1yfld9Qd7qAALQN4lJeyCS/l4
         JF9iURCQa1Gu8C3DzADP5GTztEUG0/YmVAANy/AdqaoKc3svkAzAKPZfjPcuXyLV4Zw0
         VefA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504779; x=1798109579;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hBFt9mfV16Uu6IuiPUypJctEQ8EIggGcdrOpxtQdGgI=;
        b=Jp2tslXbfQ5aD/htyo7oJ/TfqYLkXz2ugpU2w0+JvEk9BkQeu47xrRwvfkI3X5+tqq
         kI816OOo/KNCgNAT3CbUuuZaanPCKStyAUl2+MQW80sXMQrA5FJoRYQN4yvnxkNxLT1L
         /kk+lCr5u2HECadfYRiWWCC/3P8hWkDQYSnqcIDUpRgMWWzbKFq0H4C+iccnXWE7g0/c
         5nHxAjArziaRaBAHSJKa4S9GnzGrfXXc6DBl+edqGAZPv3A5AjDN6/W4mt9sVAA4xcI8
         TX47Q7+sbdybjIzB6xKRuKsb2dBs1JYhJ6usbvSUR5r39Gvl41cXebVkSRUq1ZYk95ud
         3Ekw==
X-Forwarded-Encrypted: i=1; AL+hErFlO2qNpu/Z4F/nYIUSczznQhmM6fopaqBoivv7Hkb4/lKVUg3gRlYSy5zyPILrTwFEYDG7AhbPSYsIXJ9pY9CL@lists.infradead.org
X-Gm-Message-State: AB4q+uESrGFHZAuL9MSDjmjLtVLCqW5aLjMLALMn1qcyC+tK4Hse2yd1
	Irp1CJnJ9AUl0nrG1xBPJOhvyqWUD9x66zVav3Ped35zMhsnlEORxPD+uVYscOZcjKo=
X-Gm-Gg: AZFdTZdazVerrmBY+waVy5dtn0Mp2zsBRm4CfN7lgwZJ9UordSHy36fNqeF51XgXOMz
	uO4+6iW625WBnuUzf0x3AKOS8EhGeuQA+WleZ/rIeiNXCQEuvTNw0SeQWq5hXJck0++n/OGLK2W
	epxBstq5U+V2O57ZrAJ+3VUIZPv32W6SkNkwENoURDwaXUfAI6oGykNWq09XJ7otiQoG7lKjqya
	OHfu+I+ucEqiUykrycXWYIKJY57oNam4QRVnu64k2RVuaIPOJarGy7GxKI7sIzfv9+cJC/GXtu4
	1V9IE9NaBMEpKE2UqaDJ5N5ffj9Y438itnv5LyfrLDj62Np6H/P3WKnaH5idJw03t8TwU4v2Upu
	SmHeeTY0lhldLLsC1yRgaBQOb1unsZXyBhAh7vYeBNg5X4hBZt9QYtBbnci1GO0n1TAm7BBtKEF
	kpxXbeMG4ZiG8LIiKPxmty8xlLPtnjzPw0ArtgsD00KjklM/Jk+PnvX5CLdgog+eYowLK/SrbWt
	dp/6EKtH1EMopV6fe8NGCNutjfwENbNeFsd133ikp97UTwS5y7vCLWAwyi7ALg/C+oR8DwMNEvC
	RY5DFHwV1ocu+cupdhtJFAoBhAd17VA39HTjpw/tAA==
X-Received: by 2002:a05:600c:6209:b0:4bd:96c1:5643 with SMTP id 5b1f17b1804b1-4bd9e0dea24mr23731685e9.29.1797504778540;
        Thu, 17 Dec 2026 02:52:58 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ebdesm192911155e9.2.2026.12.17.02.52.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:52:58 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Thu, 17 Dec 2026 13:52:37 +0300
Subject: [PATCH] KVM: arm64: Accept a full size pKVM fixblock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-arm64-pkvm-fixblock-exact-pmd-rejected-v1-1-1a8976c3322f@pereq.eu>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NUQ7CIBBEr9Lst5sUMK3xKsYPWLYWK5RAbZo0v
 bugF/DzTd7M7JA5Oc5wbXZIvLrs5lBAnBqgUYcHo7OFQbayE1L0qJPvzhin1ePgNvOaaULeNC0
 YvcXET6aFLbbqQtT3pAZloIzFxEX/Ht3uP85vU+W6Xg2jM6NJOtBYoz9/aguO4wPHJtYNyAAAA
 A==
X-Change-ID: 20261217-arm64-pkvm-fixblock-exact-pmd-rejected-038cc77c3f3b
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Vincent Donnefort <vdonnefort@google.com>, 
 Quentin Perret <qperret@google.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_025300_688053_159D2A0F 
X-CRM114-Status: GOOD (  13.87  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We want to accept a given block if the offset and size are less than
or equal to the max size.  This code only accepts for less than so
change the < to <=.

Fixes: c353fde17d8f ("KVM: arm64: np-guest CMOs with PMD_SIZE fixmap")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Note. I don't have a way to test pKVM so I haven't tested this on a
live machine, only on a simulated environment.
---
 arch/arm64/kvm/hyp/nvhe/mm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/hyp/nvhe/mm.c b/arch/arm64/kvm/hyp/nvhe/mm.c
index 83b74c5223c3..0833ff7e489b 100644
--- a/arch/arm64/kvm/hyp/nvhe/mm.c
+++ b/arch/arm64/kvm/hyp/nvhe/mm.c
@@ -412,7 +412,7 @@ static int create_fixblock(void)
 	/* Find a RAM phys address, PMD aligned */
 	for (i = 0; i < hyp_memblock_nr; i++) {
 		phys = ALIGN(hyp_memory[i].base, PMD_SIZE);
-		if (phys + PMD_SIZE < (hyp_memory[i].base + hyp_memory[i].size))
+		if (phys + PMD_SIZE <= (hyp_memory[i].base + hyp_memory[i].size))
 			break;
 	}
 

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261217-arm64-pkvm-fixblock-exact-pmd-rejected-038cc77c3f3b

Best regards,
--  
Dan Carpenter <dan@pereq.eu>


