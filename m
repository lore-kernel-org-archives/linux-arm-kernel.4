Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF01F606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 13:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aCTX2+Yg;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K16UjctB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AR99HK6DDi7Smb+uQVriXpELPvVNU+z019dBU0/6qTw=; b=aCTX2+YgQK2P/s
	AOqxJUqCvpEiLL79a323qkdsiH3/BkhubhBGPSmBzz62K4ENBv+VC5iC1We2GGQvM+P3hzT2qCdbd
	DBxSsQLB5pWibRbjanzV2X4o/OMggiJb/S8yt+ggJR2mvqySBq8PkB4EgAUmX0siyBQIQrHnU8+Ap
	yly04BcXkOWo+kkss5voFr6WsMVFeNmfbQKE/Qf8qHYbhjexalJ+4WVQYTKAN5nVCw/yy2rhIjClN
	GaM/HDAzYnfk4pFKybmpLA0vNmMjPmpL9Nm/NjVKX7jh7TLlIC0im2lfD5HZBbwY8KswgDswO12fI
	wf4MpjIg3Z1zIqkZ0VWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpX3-0000000DxCz-29qx;
	Wed, 16 Dec 2026 13:59:01 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpWY-0000000Dwqh-0PeC
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 13:58:43 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-33fb4680717so4930922eec.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 05:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429509; x=1798034309; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AR99HK6DDi7Smb+uQVriXpELPvVNU+z019dBU0/6qTw=;
        b=K16UjctB8A8uHXWMgZQACKEToVTklgM25/t6aGq8peFoPRPmFjSfb3WCAZGsqxAEDq
         2+K9c9CiBPcIe642NKDxrGchiTfQDgoSz4lH3QHBxrAeBD4S/4189YzN5fFN9S7+wBlc
         FnqNqWHro027Jhwg4HWeSBUBefcDJNJDKVi00nlORRnGMIBQwN1qEiCJsrDTN8WoCgXb
         U0WCW8ea8ipEaTLfFlj5fP3xfGyESA0TIflAsuA2PfX3XMINbepH4KtQhHF4SrZNrdxX
         4WbagYzeUFb8pX8Udzhkl8YC/dOXWLcZVJ5uB/PmzwMWsvnFs/STUfiyTaNE+aX7nmJ1
         sTZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429509; x=1798034309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AR99HK6DDi7Smb+uQVriXpELPvVNU+z019dBU0/6qTw=;
        b=LrQ9vjghZiPWNMR/JbhjYnmW5sRkE28s40Yc8oCYQWt3XOG0r2XJAunHTczNGCFOh/
         P9Msa4GdqM686oAWAx9xio3RVRlr1KBXJlnInWzZ7d9LHDz/UrLdbByYkXpSo0Gisphy
         RqF8w4VZdqg4yuf0DwXo5s8C3fGwWiX3sTrY2kvNZEXLg1vzLxN/D7gwjHuxmZ3dlvtP
         BXAcD3+ndjvpbofw7FbmEumK2yHR18wyaw6cccdRE37Sq0pRqL0aFqOWbWRMb8groI3H
         Zqb7GP7OrF19ob8Z2QBd0SyxmeHFiPwyoS3DbBMRf24KAJvEy/NePZTcpVoaiYpkpyh/
         F7XQ==
X-Forwarded-Encrypted: i=1; AL+hErHM+w89AYkz+GyGRieo4NjJDovSecEdTAbx/NeGd57AeMhEeuuf2Ca4P4c4dbTFZ6mAWnKrAaqEO/7hLOT3ox3V@lists.infradead.org
X-Gm-Message-State: AB4q+uExKuFXl/tMKcKD7qyIIXHRvzg9VeMNMiBkstbhd3kVJK4udzLk
	i7a6vsx478vHBuYp2wRrE+PQJJ6kwLbHrYDmYa3ciAZDOvfN85JFEwHB
X-Gm-Gg: AZFdTZdUS+HPVsQfKZis/UQfdVqFT5XCd0MGHckcgPVJyknnFjDDUsm1YxXbsy7xODY
	zzM/hAT/1+ZiBChaeItfr6v2SB2cWhIKD+9pktEufM1HCjiD0sjgRkX5LK8D0IKONJoaKffU+ht
	qMwkO9Rl2stp6UNo76AfMqYQtUmoCsUcma5OWTgCw+nighGI0lPXcOeHpvT/MP/h3ODoNVQyivK
	MvVfBM8ZLld4Py1GC1MRaYqzGpQh/WWVF8P819feWF8+CHI0dN/1kC+YirY90ERAg+WzcnUfSKa
	8tzaxHz/8aEav0xyKI4D/AFDQ6L1D7nA1tkZVgPWPxzlvK55l0opYrOihzOldokAQRU1GCcDZ8S
	DCvZjdgkBz3ZI44iFKP7ZGAsX/F5q5sOd+MmRvddkvmCvMiGprInkMtXXizUmi4yls4fqvz42IG
	TvyPbyzndEQ5WXBXqhe5uFE25RKgy0xDK4+6LpLPDvWp5ZUYDgikcKVcjRdqQYd+gndr2BgZxcG
	W7ONDFD2nVS4Dhk4UlqMpaxSzkJplBATZ7GxjEe6gVIdx8rUTDpgKP8aaWS9HDCssYtLNoBSYqD
	GJKbcI1imakYFgcLTAWS1zR8qHHoO+n6TBVzV0H5IdBs8KdWTGPawQ2uEULnpKDtNWKZpOZxjna
	CBzhAFRarat9IImMnFcoV
X-Received: by 2002:a05:7300:72cc:b0:386:cf0c:8482 with SMTP id 5a478bee46e88-38a577d22c0mr2823034eec.24.1797429508963;
        Wed, 16 Dec 2026 05:58:28 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm12212946eec.11.2026.12.16.05.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:58:27 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
	Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH 3/4] Bluetooth: dt-bindings: net: bluetooth: Add BCM43752
Date: Wed, 16 Dec 2026 13:57:56 +0000
Message-ID: <20261216135757.2179563-4-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216135757.2179563-1-weihong.guan@gmail.com>
References: <20261216135757.2179563-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_055837_160817_BFD322F4 
X-CRM114-Status: GOOD (  11.68  )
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

Document the Bluetooth part of the BCM43752, as found in the AP6275S
module. It needs no driver data of its own, so allow it with
brcm,bcm4329-bt as the fallback, like infineon,cyw43439-bt.

This takes over an earlier posting that added the compatible to the
driver and the binding: the review asked for a binding that permits a
fallback instead, which makes the driver change unnecessary.

Link: https://lore.kernel.org/all/20260628095500.29810-2-hugo@whynothugo.nl/
Link: https://lore.kernel.org/all/20260629-cope-hazing-0523f9387b0b@spud/
Cc: Hugo Osvaldo Barrera <hugo@whynothugo.nl>
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
 .../devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml        | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml b/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml
index 612d21123a..a0bcbad345 100644
--- a/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml
+++ b/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml
@@ -17,6 +17,7 @@ properties:
     oneOf:
       - items:
           - enum:
+              - brcm,bcm43752-bt
               - infineon,cyw43439-bt
           - const: brcm,bcm4329-bt
       - enum:
-- 
2.47.3


