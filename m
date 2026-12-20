Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0FCC606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 05:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V2bjXVWm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8ayQl2I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:References:In-Reply-To
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=u4ZSTPeSxKtRlmrIQC/rWa+9Uaw8vwpEVsxu9yrv9UI=; b=V2bjXVWmDii21QcOQO/Nvk2pU6
	qBZhiAXwpobW53sWPF3ikZmQe2uT5uH97YejDj0z1JCa6iYoghDxKAkJrR2GCj9SWXJcAuUaiNO0y
	GLDbt+plVHQ60/Y2tCIJBceBlZ/Dv0jrUAZnpruyklujQxtwvMFT5L1hErP/G2rwCMBnXe1h9VRZ4
	hkuWUCrAhydXqtCKMZgBaM6T82OdiIrDVGfQnYzFxacq3DPxzDbuD117c7iJiMwW87ITVEGOcOEVw
	U5NdwrP24/Khi6z6PoCuv2lrUz4Pa/Xy6iIDeh+vde/pswYHmfCbys6OnFBEv5tPBKmcsh0HJGnLu
	mxJMK23A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf9AY-00000005ibJ-1ZBw;
	Sun, 20 Dec 2026 05:09:14 +0000
Received: from mail-lf1-x12e.google.com ([2a00:1450:4864:20::12e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf9AG-00000005iYR-26bH
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 05:08:57 +0000
Received: by mail-lf1-x12e.google.com with SMTP id 2adb3069b0e04-5c3a2476ee5so2162245e87.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 21:08:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797743335; x=1798348135; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u4ZSTPeSxKtRlmrIQC/rWa+9Uaw8vwpEVsxu9yrv9UI=;
        b=b8ayQl2IYJuwbq0oPVgdDVn+4IAU9OeVjsBBOShnstnDKrYSDCrGC4d0ptT0I8W3hn
         hRYLt457xzCsqJVyw7yJ3z5sTiJknCs7zajGC2LIMCGjbgVG75Ea2EXD0lZZGMhCnG++
         r5HaaLgoqg0C+NLBGpVl0Yy2f6ti7Gtt7WE+GYVjy5CnNv83jHFAzpOiFWKmkMV9Kc8/
         MF//SWr5AOEwKlr8enyoOhjnN8YHN4CVqJNVscs2Jeyn7/4jCok+M0eMuq2GyjdV5PE7
         QlLfNQWMNJFiY2i0kaDCFbEQKYIsoI0E+pAcEdm4twT+HNPLr4k3Fjw/ibCtRZuyVVQp
         7hEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797743335; x=1798348135;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u4ZSTPeSxKtRlmrIQC/rWa+9Uaw8vwpEVsxu9yrv9UI=;
        b=Cy85KtqtWA5zJDiyslmuVuFASWVWUpkXKkDrJGwYZnDmJ9szZhUX1db0HHN1aIzjKv
         ZYAPYuV+0RtK/mJ8XTfY2He9Dvru/NrQUVd45Pqevml+rXMcCcbKAlvgV7/TFwL68gHH
         y5lVBUiJASufwTrpvEIAL7XBWCbWatGItcNdXSnmE2+CWvE/DYOzgZkRp4+GTqECud/p
         9dGTANXovNRw9xOUgHrZBj+zHwlyuAnndNp0Mzt6/BfOEScuttfWwLkfpMFAaAp9zuua
         oK5FxdAC0QYS2Ne/a9OMVGsJbkoJBiTsjfbWRVQI7X9FLnPSTeCy5PgDci3Pp0JUGX+V
         1Xbw==
X-Forwarded-Encrypted: i=1; AL+hErHlL8JiO41SqniHZtYS8ER2YLSTNVaq1302qEPzuM6NDhzoCnMkEYPSDnTNeLM6399yaWpVwMDTjZI0Lh6sG2jv@lists.infradead.org
X-Gm-Message-State: AB4q+uFe+JW5YpR+QDfCFUjH6g4+DWbq0bSy5A1qyTXov/Afxa5uaEZz
	M/z9Wf4kW0xNSn/4i6OD0GbVsA4uZQOL4mRsds8r9vkn1oVOB4lj5JMi
X-Gm-Gg: AZFdTZeJeChCqcjuJfPch5Vzw/wFNjGa8I31QgyN7xHoB6vBq9/0v+yeY56aGU77jKm
	Siem90SoGlnxWwRA4QHoTOTC3mySJye6BKAotbMKx6pWYXbBo993ajorn2ZojnygjPhfffY7a1x
	g6DH4PVEr0YhCbzEL9e2a0duuHrtcVcoZrJyhFLSb2RqE/CTXO55QUgMcnqTeGiUpiThH9WPUV2
	PtlLRS4+AoFU5fRcXjxBl9IFjWyAzGiteIpCErjY6KpzEuec9HGUgMwaTdeGmJBJTm+dV++Ko3I
	TT9K8EkAwdK8Wm8jr7iJ/thg5kv/VmVLC5l4b+znr8tGh2E0Q8+EPYoj/micZ8uKIOV82fmAmef
	m1Fa+TfJw5Gzi4dd5yh7snMUdoija+FbIPMOAB8DodhXU5iEV1o53RBNlkDZD0yl5xZ5FMJibnX
	0ovRmQsgct6ZeZg7RyCOxUMFzb2SZKHbweu1A2zMsHuLb7dq2Dh+25YSTQ0cg6+FmESlYYwc3sP
	uTBxN1YcUECz1cU8LC54CItXqglGUBNl+bUzmIDe/gLVFmyNul3NN0IpatHTK1S+QYoJAt0jTvj
	94HDd/gycipEfO0HQhJYyETi+fqtLD/2ccO/BYk8uxP1C806+5WXlT4HXhRpY5FKRlsktHpMffh
	m
X-Received: by 2002:a05:6512:31d0:b0:5c5:7880:4a1e with SMTP id 2adb3069b0e04-5c580a305aemr619869e87.35.1797743334465;
        Sat, 19 Dec 2026 21:08:54 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1b4e4sm729088e87.80.2026.12.19.21.08.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 21:08:54 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linusw@kernel.org, p.zabel@pengutronix.de,
 ulli.kroll@googlemail.com, linux@armlinux.org.uk, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, willemb@google.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v16 2/3] net: cortina: Add CS7542 CPU network datapath
In-Reply-To: <179744728053.3136.5983795390339355853@kernel.org>
References: <20261213-b4-cs7542-ethernet-v16-2-0cf059deb94b@gmail.com>
 <179744728053.3136.5983795390339355853@kernel.org>
Date: Sun, 20 Dec 2026 08:04:54 +0300
Message-ID: <179774309438.12.12360085804332987154@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_210856_594899_6374025A 
X-CRM114-Status: GOOD (  12.35  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Is the 16us CS_NE_RX_SETTLE_US deadline a guaranteed hardware bound?

I haven't established that. The delay comes from the vendor driver.
The current draft waits at the tail and can process an earlier frame
when the next descriptor is CPU-owned. I still need confirmation of
what orders the DDR writes against descriptor publication. Neither
cache maintenance nor the traffic tests establish that ordering.

I've switched RX mappings and syncs to DMA_BIDIRECTIONAL. Before
returning a buffer I clear the cache-aligned range covering the
header, data and FCS for a valid single-buffer frame. I clear the
whole mapping on errors and for multi-buffer frames. This addresses
old data on reuse, but doesn't prove that DMA has finished.

> Can one unexpected descriptor permanently disable RX on this port?

When the buffer list is valid, the driver can drop an errored frame
and recycle its buffers. If the list or ring links can't be trusted,
I still stop RX on that port. Advancing the consumer in that case
would risk handing back buffers whose ownership I can't establish.
Recovery currently requires rebinding the device. I saw no split
descriptors over 23 ring wraps on Almond+, but that does not rule
out a split on other traffic patterns.

> What happens if the reset provider doesn't implement the .status op?

Probe fails. The drain sequence needs the state of NI, DMA and QM.
The CS7542 global-controls series supplies all seven resets and
implements .status. I've documented that requirement and replaced
the undefined ARCH_CORTINA_ACCESS dependency with ARM || COMPILE_TEST.

On Almond+ the QCA8337 supplies the RGMII delays on its CPU ports.
The MAC must not add them a second time. I've clarified the fixed-link
example to identify which end supplies the delays.

I've also changed TX to linearize and zero-pad short frames to
ETH_ZLEN before DMA mapping, and documented the 64 MiB no-map region
at 0x1c000000 for the supported 512 MiB memory layout.

get_device() alone cannot preserve DMA translations after unbind.
On teardown, if I can't stop DMA or assert reset, I retain the DMA
buffers. I've excluded IOMMU-mapped devices and limited orphaning to
unshared skbs with known socket write destructors. A persistent
failure still requires a reboot.

Thanks,
Fil

