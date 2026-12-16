Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 042B5606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 11:35:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iIq3Ye2g;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ezxf6lJX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XA1U/GwqjfA5m5wZjJWW15riV6OFOZ4f55nESRipbC0=; b=iIq3Ye2gosgOzf
	Lkk+tfLx/EuedbDuDk4vKL/lTpnscPrNndeYTdMyF5pW43Yft4w70K5AMw0CAdVolkaiM1+2dBMqQ
	AFW1ealicJ8H9bEpQCtibVt5UnK9VY6812vWfC+e+NzK1uiezuz+jM1qMjABEiTbR62SR+SgS4/g+
	NY1z14LJVMyGa9tHKm/vSzJxX6XStdyxla/H0qmBKK847wDAADaU/mqR76XyQLL2XTuftw61bn3sR
	rPUdQOS7VSVvTO10WMm7onPaTzqiPy1VqYelISlz0Oida91V42tSLDzYd/nIADRBMsh+WkwqKe7xm
	Y3QcHrmII9uneJ/I6/vA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnHt-0000000DaGu-32YO;
	Wed, 16 Dec 2026 11:35:13 +0000
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnHm-0000000DaCZ-2tLq
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 11:35:07 +0000
Received: by mail-pl1-x630.google.com with SMTP id d9443c01a7336-2f4f5bf835dso13765475ad.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 03:35:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797420905; x=1798025705; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XA1U/GwqjfA5m5wZjJWW15riV6OFOZ4f55nESRipbC0=;
        b=Ezxf6lJXGONcoRDV6WkEJ5xoXGd4OpexgY0y3yhtbw2xT4CgM+C1QSDErBFxaxYWjm
         YDiyn5sRdpV5/W0YGvnsLvzqBjP8IO/h49KBDyciG+/PHR+2bTzWM7Ws7QxZvbrpY4Wj
         ZF6TQIKmTjEnZ7vjlZmOMISIOoTFVQ3ARDkT4t1ROveW5nkrDt2Ek6tbbNQZyzv5Z5Si
         e0SYaqK4NnALQ/yamIjvPxyOsM8VCET8Vw1cTehuQ9eZvUYHK1YXoIjzMZ3n0ambABy3
         5ywZO+fRiTIiF5F+Tm9GOSeOkONxqnYrdTm+F9IebhMtFeMIt0aPFsvKUymP9ICUVbWM
         AOIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420905; x=1798025705;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XA1U/GwqjfA5m5wZjJWW15riV6OFOZ4f55nESRipbC0=;
        b=erxhPx8UFV/SZN7bbPB5/ZtdrGkHg2Ui/0GxxLd9Vo43UggjrjcMUwh2HJWAUdDKiK
         NXci0I4WFYh38fftLs7D+ZrKMsBE8svojCOmhmdv/SXDXle08FHq7CqO+66yBsQLlhBB
         3XTzF66qXrux8LKLGRlXxVOECTDSFYNucQ6fbXTwRbR+kFVjODHSGdsGWzxtOy0rwG0U
         Y6nikS+xuh4l0RP96yHc86rwVFBU5LFygqoYbvrfol1QuekwRDGMyfWDBJy298qaVVN4
         fLlozSofI78vnFbkmdAuBf5rWlyt86z21vAG4cnZaB6TUT2fwrS9PUdCoaclvy1Z8w2n
         zFfw==
X-Forwarded-Encrypted: i=1; AL+hErHZqvG35A4Coalt0udU4ZaXE4g6uvYJdPZF6+hOnxnn+JLlQu8IO9YjLJe5Rl1yIYmN2BhbRCgrW1hEYttZtltf@lists.infradead.org
X-Gm-Message-State: AB4q+uH4R9igJOatQoOq7pa+AcRT/sQFKnpvu/LJAKBu21qaqwxJvz/n
	eK5rzQPYH8JzyF//cRXz+/oIBwQfWN4LRvWYbrmJnfYcySqmYALq5pk1uh8TyjF4R4k=
X-Gm-Gg: AZFdTZcBIB9t01m+uEluBmOekJyhF8EKbGv6j4Y97M1mLPLYq7YhSJlYWb6bdmtKPWA
	MrIU32DyAUPiojTO2+M8xVUN7EDlqJ2sZLraZCSrTRcmQsjcoZBGjCaVXhW4nhH4RgUTGQc3Df4
	UPnxEaFSfCkoC1Jl0shOeVQzKwhMQBLyMAGiTIoYg/E0GomA+wkpfDKhmdSNG06gbZPQmLdRBvK
	t+YU59bM47XpxugFCA6LMq/bcMx/lJK96MoBRTFLXzu52bdRs9XNW2IkH4hZNMoPf2m1UPosphy
	QuNDcq7PcvUeigLtKOBJ/qJn1M9qa8mBxZum41cetIOqMxl4cdTs1nfjQy66gF9yBnQiLwoImT5
	9iexOQjlQ4iqgsi6XADvk+p9Gr0nzWrVDRoq8Qn15WO8MFs11UrQ32U2ANPZNa+AC4MNluFGpiT
	SDsX/2Up7gNs0pBtkjQ7cYcDxSNShqPbmrC1vj9/t7p1R+47W5h0iwxqAl0ykKHo2rMim8kh8Zc
	J3suoINNJRcDZbmrrpx1tPDr9ohL8b2oOduImp+mcaUjliLfVBqHeHw0PQldjlXVNbStq1SMEfP
	TR5/+aEfLXuxvkA1S6kH4Onrmu/e25E5YRfdirvrX4Sr8L1frmje5Fc=
X-Received: by 2002:a17:903:1aaf:b0:2f0:436d:bdd4 with SMTP id d9443c01a7336-2f51f2945f4mr19061415ad.32.1797420904826;
        Wed, 16 Dec 2026 03:35:04 -0800 (PST)
Received: from [127.0.1.1] ([2001:fb1:d9:ff42:dddf:39c6:d718:98e9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563a5sm48720735ad.28.2026.12.16.03.35.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:35:04 -0800 (PST)
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
Date: Wed, 16 Dec 2026 18:34:26 +0700
Subject: [PATCH 2/4] crypto: sun8i-ce - fix comments for struct ce_variant
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-hmac-v1-2-c8228105579b@gmail.com>
References: <20261216-hmac-v1-0-c8228105579b@gmail.com>
In-Reply-To: <20261216-hmac-v1-0-c8228105579b@gmail.com>
To: Corentin Labbe <clabbe.montjoie@gmail.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797420894; l=1184;
 i=woradorn.laon@gmail.com; s=20261216; h=from:subject:message-id;
 bh=PG/VzRlpAf4gJrKOo+PqgJ74H0zW0IohUP/kSF90a64=;
 b=ZIhMjycTDg4f0l0IjfPZvUM+OTUWvCawBTkxvpMJWMOuUbtOwG246Gc7pbnRucUjLZvZBNeux
 zKp2EsuURXjCDXKmpQx54Pymk1cLqHY8WL/YpQ8g6tJdGnDN1bQnpFt
X-Developer-Key: i=woradorn.laon@gmail.com; a=ed25519;
 pk=09CG5tPzKdbxTZ2p/lBj8R4qtV1fkOfvb7kxtXCzPdw=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_033506_737248_C92AB6F2 
X-CRM114-Status: GOOD (  12.28  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update the document block for struct ce_variant to match the current
struct definition.

Signed-off-by: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
---
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
index 60fdba963023..349d0736e0e3 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
@@ -128,10 +128,11 @@ struct ce_clock {
  * @op_mode:	list of supported block modes
  * @cipher_t_dlen_in_bytes:	Does the request size for cipher is in
  *				bytes or words
- * @hash_t_dlen_in_bytes:	Does the request size for hash is in
+ * @hash_t_dlen_in_bits:	Does the request size for hash is in
  *				bits or words
  * @trng_t_dlen_in_bytes:	Does the request size for TRNG is in
  *				bytes or words
+ * @needs_word_addresses:	Does the hardware use 34-bit addresses
  * @hash_hardware_padding: Does the hardware support hash auto-padding
  * @ce_clks:	list of clocks needed by this variant
  * @esr:	The type of error register

-- 
2.53.0


