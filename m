Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CFD3606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 18:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S2tw1HRR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aj4AUTY5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=b1qCBNpPrF96AVUvtYxlcpCaDnSRQF9zaJvf4DR4msg=; b=S2tw1HRRk6zUOl
	uaVlvqI2CH3QvN05+0qCqVG/vjT5ls3pB0A5vGLZ1V/YqDjBgQBhzTvnNQhOk5edLf2ugu4qExnUp
	G5oiOz/OKZSHs/DEmbjifGcWmgbmywW2Ye8kCzkkEYfxL5SJpe+ZGE6TE9V+eiELTdljAVFSzU2hs
	2IOYESPOcwiCD/ZgLJ4VgmoAPc0jw6LwIhN8By1LwsMNCRrKuaBORq54eZdqfpEMdW4iapmOHm4zG
	D2/LcjIOYnIHbqzBN60YJu/fqva0uvjak9LR2bRubc1xDVeqiAnALDnZFaATm3XUJ4HwlUle2dAZ1
	dFO9bDf8cSoP6KD4Epnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGux-00000003vxl-0vP9;
	Sun, 06 Dec 2026 18:24:59 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGut-00000003vuF-2TgO
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 18:24:58 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5789060eec.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 10:24:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581495; x=1797186295; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b1qCBNpPrF96AVUvtYxlcpCaDnSRQF9zaJvf4DR4msg=;
        b=Aj4AUTY59mz/K9t7axUNfKcdQQth84L0IMyPTyEWLbr3jrf3d2UJO4edyACCPf2fJa
         pJfICSOX1N51kyHoPqEyesDN+dL556nbgOkWgoANCaxlf2JfPlxnBlE6H5V3LbjhG+mH
         KrQk7yEfgyKyKDYbNwWXLbeBdKWGnFH9lnFaYi2uxizGp4RWuH9PD3JeiWay53JzePbj
         5c9M/LMYabEnw86qtExNh8+4u+x6vEgtdtFG4Y5Ral/GhzKexMOnrV/1CpS34xmr8Qq5
         AX0w339J4M9kEkYQ/i046kKhFOgL/jggdxdRRu7LadmHuvqb8cvxOzPVZl097wRyOsEq
         N2Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581495; x=1797186295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b1qCBNpPrF96AVUvtYxlcpCaDnSRQF9zaJvf4DR4msg=;
        b=JYUqO7Glreyl5EoqMmrI6zMxG46wARR72or4D2GY/AUGBkfvYMy+hx21uCTxyaEUZp
         HWSrKlmYIlbl/mpJmWZo/9j8Pjnpx5hUTsTzbWC9e4GHYjWjSpxEg0Q4lyU3hTWSE6Su
         hukTcapg0Y6LFHzj2yaY7UaliEHZzccw8tQ7+de/U8/Q5hqAPIKYWhlxzOIuqNRydP7j
         zQ654rsLNjax8uGAD6fq7A3dNi3x9e+RX9HRx3XJVHFK1VeU4rTYCBQmjSCSzYRsSGBK
         LEXQ7BPR8w//PUBbiIyFXC3GK4u3Ku7PFBE5mrXEwixqL2hojE90o10pHFqiShKfORbS
         01GA==
X-Forwarded-Encrypted: i=1; AL+hErFf0orB4HE5YvI5YmsvFvHExTwETvQpwTxh/3ItlNnpkUS8sHwesZ3VNoErszgMDu82ay/mpaUqpXdcB1gVQpnM@lists.infradead.org
X-Gm-Message-State: AB4q+uFlZ7IJuNWR/2fEQvveOfESnzSULgNyBAiEx8xP7txJ14JYWywE
	jfFKdZtkJAK/AZFU9aimkB1MoHO9wbcmshg0oqSQzmprOl3/PdyHwt6P
X-Gm-Gg: AZFdTZd/ZfH/g2fZEq1I/3E3Q/Myrwr3eTj+IiN/OErs0gfifGt2Y9wWXy8ZaJ+zV1t
	GPLFYmjb+B8GwNsQIkjYqdQojXngeZFzTbmZxA6zOhxrBZ+S6vGzC8/fyKw53UFKZeqYTK7zSA7
	tX5CftcplCmMkgZUnUkFvT1pYN6VC8X9bQFjTppwfNaU6pie/jZKJ9M2PDsz3k+g0gJRbxvfvNB
	wjymJYFoTzjTZlHS2NIEODmppQfsLnRdxFYVIehOlFfRqAdlyS7ttrTovR/kIcZjojqKFlGhOE4
	/LzxQv33VrV+fPHYZz3oafd5D/xX0/tvkTMBqhxDMB9AE1Reh5JTjoUyCjMU4T8W4rt9/SjDTPU
	ikFarOeYrK9Ff5POrJKnQkK+BhF+SHfPXq1fumOvweP5eKnLpFCFnuRIh7f46BhIotT1ILpX/Jh
	Gi8l3oICl+ZVjikhArHH99AYZ+oRsw83I6yVKUGS8ts2gNa+UOjYOMPyl/j5YkJPEuZ9gspXeZg
	8LXKDwW4ezOcU6UVonm7hnaOkAlm0UXDJLbbMPE4RvbtJFUpfe0okyt+zklrzgo9/UC507iBN8c
	fs9g3YcCCtRHYNEGEJsjnWECZbyk/J8aQpTGApbKqdITkc0=
X-Received: by 2002:a05:693c:8843:b0:381:c532:3d88 with SMTP id 5a478bee46e88-3875212ff71mr9425800eec.23.1796581494501;
        Sun, 06 Dec 2026 10:24:54 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm33301315eec.12.2026.12.06.10.24.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:24:54 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: linux-remoteproc@vger.kernel.org
Cc: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Shuah Khan <shuah@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC PATCH v1 6/6] ARM: dts: aspeed: Add opt-in B650D4U SSP lab DTB
Date: Sun,  6 Dec 2026 23:53:04 +0530
Message-ID: <20261206182304.105150-7-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_102456_153269_3EC3AC27 
X-CRM114-Status: GOOD (  11.53  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add an explicitly built lab DTB with a dynamic, no-map SSP DDR
reservation. Keep the search window below the CMA ranges observed on
the B650D4U and let memblock select an available base.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 .../aspeed-bmc-asrock-b650d4u-ssp-lab.dts     | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.dts

diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.dts
new file mode 100644
index 000000000000..c4f96953fa3f
--- /dev/null
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.dts
@@ -0,0 +1,26 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include "aspeed-bmc-asrock-b650d4u.dts"
+
+/ {
+	model = "ASRock Rack B650D4U BMC (SSP lab)";
+
+	reserved-memory {
+		ssp_memory: ssp-memory {
+			/*
+			 * SDK window size and alignment. Keep the allocation
+			 * below the live board's video and graphics CMA pools.
+			 */
+			size = <0x02000000>;
+			alignment = <0x01000000>;
+			alloc-ranges = <0x80000000 0x1c000000>;
+			no-map;
+		};
+	};
+
+	secondary-service-processor {
+		compatible = "aspeed,ast2600-ssp";
+		aspeed,scu = <&syscon>;
+		memory-region = <&ssp_memory>;
+	};
+};
-- 
2.47.3


