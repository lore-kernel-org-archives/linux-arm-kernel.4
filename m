Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC81A606A6A3
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 10:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QmovQGkU;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=b7iOSF4i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=B+lhDjMezeEXkxjkbRpptJa2/DCoj0pD8pjtsjjZQKg=; b=QmovQGkUxED6vk
	h46QvMQ1dDoDRypfmecCkO1KFkhg25pzhwGI/YipadYZvMSx48dOS5BC4pbxPVlmodMzwAv01Wdy4
	qmElkzHccE2swr54HGoKlFXYBQhnweGSgZ1sp2Y/KPb9q9SZLSCOINa/Eg7FeqkJg0qm/Qk2cj7i4
	hiPBoHIAoYPIVx0L4GFu7bsKG67doOGbaHrPAoAIgngfnTd5BYSYgkTQYnb/ujd1r7rm7LS68ouuO
	7W4uf/+4KXvSrfqTQYG3wToR185P1ChqYSrnNueS7wV5HaMYsPSrkw0G45Xg96pbYNLUUEv8UbWRX
	irxDk83ZK2T23F6ETEOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbb1T-0000000EUxK-3Iyt;
	Thu, 10 Dec 2026 10:05:11 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbb1P-0000000EUv3-3iDM;
	Thu, 10 Dec 2026 10:05:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796897104;
	bh=uNQtHs55uHWwDLPcxGRdzMNGYOkuzXxooofoX6QaOnI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=b7iOSF4iX6sSDD4w8YiAQ1Y6yQrrENu09tApLPK3wuEPpnQO+iiZN25Il7AdySYAS
	 /IiXs+GJ3X6llQT0F/DydOanABGdgbboaHFQN4fjbKeUfhcWfQHwJzKbPwQOL0azfi
	 tJs7523OxqTfqcWaazDgEaO1+gV4GmawmYN2QI++W+EIEHsENNYEGGGTaaTTkWY0Hw
	 6bm9fNFiP9dzZzPMkEnALO2+ZR7hr6p2KhmWvi065fuN9UPaPiu8CpLPwspkb7VXT3
	 IF/ZrsqrTCJzic8/AkTPMKbvfhFf0djPyvAUf/uwbPoMf+ZFfmaLjAy2DRf1rs2uxO
	 3QGeVHjPOMOmg==
Received: from yukiji.home (unknown [100.64.0.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: laeyraud)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 248D817E03CC;
	Thu, 10 Dec 2026 11:05:04 +0100 (CET)
From: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Date: Thu, 10 Dec 2026 11:03:49 +0100
Subject: [PATCH v3 1/4] dt-bindings: usb: mtu3: fix mediatek,syscon-wakeup
 enum indentation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-mt8189-add-usb-support-v3-1-c013073fe561@collabora.com>
References: <20261210-mt8189-add-usb-support-v3-0-c013073fe561@collabora.com>
In-Reply-To: <20261210-mt8189-add-usb-support-v3-0-c013073fe561@collabora.com>
To: Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Mathias Nyman <mathias.nyman@intel.com>
Cc: kernel@collabora.com, linux-usb@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796897103; l=1173;
 i=louisalexis.eyraud@collabora.com; s=20250113; h=from:subject:message-id;
 bh=uNQtHs55uHWwDLPcxGRdzMNGYOkuzXxooofoX6QaOnI=;
 b=MGdgYIfPDB9EbYPkLxnsm+gZcNkl7xhTcWwXtXusPBPj/CECNvjQWLwLnokGm/eVzxghTnNYh
 3U2JkZSxRxzC6zmAZqD+TLAXNpjWjbbT+w3nRta+LsKvqoaKeo7Zx9I
X-Developer-Key: i=louisalexis.eyraud@collabora.com; a=ed25519;
 pk=CHFBDB2Kqh4EHc6JIqFn69GhxJJAzc0Zr4e8QxtumuM=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_020508_093792_0285B17F 
X-CRM114-Status: UNSURE (   9.91  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix the enum indentation in the mediatek,syscon-wakeup property
description, so devicetree checks can validate again the third cell
given value with the ones allowed by this enum.

Fixes: 0cde051e5465 ("dt-bindings: usb: mtu3: add support mt8196")
Signed-off-by: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
---
 Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml b/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
index bfcf13acede0..5de41491f060 100644
--- a/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
+++ b/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
@@ -206,7 +206,7 @@ properties:
             107 - used by mt8196, IP0, specific 1.07;
             108 - used by mt8196, IP1, specific 1.08;
             109 - used by mt8196, IP2, specific 1.09;
-            enum: [1, 2, 101, 102, 103, 105, 106, 107, 108, 109]
+          enum: [1, 2, 101, 102, 103, 105, 106, 107, 108, 109]
 
   mediatek,u3p-dis-msk:
     $ref: /schemas/types.yaml#/definitions/uint32

-- 
2.56.1


