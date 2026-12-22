Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5454F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 05:31:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jOE/svbD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=KlCH8itZ;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=LoiTfrjE;
	dkim=neutral header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ac57al7p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KTVXk5UJa0uBfhrJyuWmy5J3bksJHrn30ZvaUnxeWOg=; b=jOE/svbDNk+DvT
	JnwDWiM0arm+SYkrldL47xnqCeSmIWL46RPVw+GZ3GDyCaox1eavNwgYh/U735e/Wuo1QJcQ/LJZ1
	XCaW1Y5bjgbEM5DswvXo+tzEUiBNMl1DZRbzKp3ESYdzV20eWxfVthY3sylYv5Kz3sn3InFEbt3a1
	Cx2Hk3mz/Fpm1IktUmq6yeTEazEKzXDchUGoYiibfJCfMGkJYK9nz7cUH7Yf7qKH79u8P1f1NAlQC
	8Nb/A66YiogeruG85HZtGnfgEiWERJd2vu5kHpH9A+Bz8w0+dqgp7kDHqUB7OdR7TvTLDIu7ZeHlV
	VUYtnXrBG6MoiXhd+2lw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfsTQ-00000009laE-0y0X;
	Tue, 22 Dec 2026 05:31:44 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfsTM-00000009lXU-3RWI
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 22 Dec 2026 05:31:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=KTVXk5UJa0uBfhrJyuWmy5J3bksJHrn30ZvaUnxeWOg=; b=KlCH8itZXyLhLdSEc+qXBWIcP1
	mJQPUGtgQ7JOMzlPVzJ3SnQRsGD3rZKJx1ErAXv+f0mQfOMN7SlsiP9+c5p9GL9sWrM90igknC00y
	H5D5jmvrVhhMTyz1ZxENW4zMWed/RmNsSleLFhGNXVzDlQS/G+E4TBcjxg127ZpaJLNVes8hvb9G5
	O70sSbjWUdlX88gOCS4TtE3hoH73yOjdQGpQXrusMAlN/NC1arLwptyKM0lg6AaObNOUchKb+e19t
	wSDo2/mkZZPwLmv3cjIcAVsWRdhxZo5Mrf7Dr+x0ul0F4umkZceexWtpFp3kjou9O/yB1wrjWhARV
	umPNH3CQ==;
Received: from fhigh-a8-smtp.messagingengine.com ([103.168.172.159])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfsTJ-0000000B7lO-2ARu
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 05:31:39 +0000
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 7CF521400237
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 00:31:36 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Tue, 22 Dec 2026 00:31:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1797917495; x=
	1798003895; bh=KTVXk5UJa0uBfhrJyuWmy5J3bksJHrn30ZvaUnxeWOg=; b=L
	oiTfrjEktfV/38f59XPl31N4e7juPWjL5dh8JT+EaCGKO69OKMZbEnznov0OzvJB
	SlNO5nttDUX18wI+xfEIVpkm8zoDMI5zGII+J90rMXUkKd+gQZ/PFnM/Sz6WCHUq
	GT9fNLlIA/rPGFR2cM8Dxt0ZgWq51krDsCrTXVOr96WrUTZC8D4oysWXK+/SiK9t
	V3g5HCs9h4B5Xk5XzpGYmhDk4rLsndQi4a93zCNpm91IxYOyVRDdvmCxv6ItiSn+
	oi6SRW5WF95m0ZBwR2G2QY+6SCCfWy6WssEBuUBaZh+T40DEkl0XpQpNc84e4XfZ
	tmDYj83mvRbQcw+KDpO+w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797917495; x=1798003895; bh=K
	TVXk5UJa0uBfhrJyuWmy5J3bksJHrn30ZvaUnxeWOg=; b=Ac57al7p85yNQ49w0
	R+7HeIt/e5mFnpQl/lDXf3JvySkNYoKCq89BijcNMqgT/7c5Ry+usRsEcCtAs5zN
	3e9xKwcsx49EX8wI8wi5Qa+cIgKG0iLgLDadjR36Q1RhCKKUG2y0n1gFOwwEgSc6
	ANd2QRchLfTKZMXcPnb5SwSR7Z+Rqch1ApB1Ep+D9mPTOonRTTKRfVDRs+CaQD2h
	pPMfqqAT+yJIrkSU77VWyeERYBCA0CTfd2bEZKfwvtMs5wdMOTr8yBskOyQ9Yp/t
	QRxa4CTvm2/Tshm4hPIvgvclHZ0sxAUM06Ofw85Bv9wFj5RewY6rrQQA+eeJX+GQ
	9RnfQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797917495; d=gahingwoo.com;
	mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:mOhuPKVgqsTHY3y/0V1upsXIejPulHw6ThFb3RUTGApQWAY
	i5GVZLML0Qw6/lalOy8qBfnJfJmK61mv56we3mV8n/UpeTWj2Yao5RahyIchJZHi
	im9WS/n+C2qpRvK9VTIG6Ua5iPeQTTImPSKd1N+qeE/WELsg1owkFkTO+45zbTh3
	dPjozVn3Dy50xFmk/QrSpHU83hGldp8JFG9OE0jV/R8hVCS5Htr+ahfmW2itU11K
	lExg9O32SQ8Cuhc87w74a3BufStwMIWfiJpU6vZRpXV38TH4O4YFgpYB9DAQV+fM
	ZOIiVz5eD7P4iXWwQbBm7q+zqyeYZVe9GsVYt6A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:YVjjwdRYkQsukFQE7XFpMQyx6Oa+bdAUZSioknxXcSY=:DH1EFUheWOIAy90fCLCHVeeshCaxo/ab0O7PxyeDKEY=;
X-ME-Sender: <xms:Nwsqa3Oxk9l0KEDoVTnq5Odo0mrlJ_YqV8ARlAmi10ToZRjQplTMgA>
    <xme:NwsqazNhLUG4eCSeiDfV9PVzVH5tGmOT4vFbFYyEqooHktCVbjAm8HEqqMHLMbejM
    yWo4WTkyajPtxqVGbCq2DH_AO6VRN6LFkPml273PUAi2CMfHrdMvOvbqw>
X-ME-Received: <xmr:Nwsqa7nvSah26d6NMqiQLJDQldwJsSRyYMSAAA_7IedIT1BGlt25QpyFJkakr2wgTq7_bU2j0zg5YPu9P-Q1xw3nbxDW_5hWHXE48i1Dwg>
X-ME-Proxy-Cause: dmFkZTEd6pAJDXwq+2rzR/auOvu5FL3o2HMjGiwNUXaWZ8QvQFCIp2UeBxSbuH6wR2/1QZ
    Wu5Vz99WPpoGPmdjPSzmySqxEm3HF2l5A67tCawzJBRWYP811deoZbYdTLT1eK+Y4rrUWw
    sAmGb16lwLIoxht2TPWOchT23wie4eQfZFJLdMYIwtuCKx3SbLLDWK+wbSbWEQBdxM5ssL
    eNe51SdFCdcKH/zJmFsuvHn2eIcCg3tZIpFbP1PZT9sIUI5JzivzyCfrmcITTYTKeIvWBH
    4sZK5JIRcfdliqJJD9Va6vxt0hvEPetvqQQBOG5Ycu32E6OqtoV4EqP7nVS+1yCfSFz2Ay
    Nu+8lab2P+PxsWbGvSGRcVBogvJcawFUy5rb6u887qSbpM2YZmiLaJiupqA5uWkPfkkqKs
    pWZcLvLzEDc7IJpMON6K0Q/m81ZVDlHGZiYjgzd0VOjY4hQu/sqW3yflPO6opkigJ4AzUM
    KqFgf0zFHU0XzAUMLIJIZ6tduBxguKJSlUKuCVGij+v8nvTN/DnJuSc5OTl5F4y/yAb+Pc
    kWS6slKhS6vDDkEiWglx/HjKHhhQUjpx0y2kpd9X/pAXVyF2NURPL6v4ZOMrObQLdXHFYB
    +/0cA9qX40h6YK6hc6i7a+5Q88P+r7MMZ9Md/uIwUSR7JA8IZ8WDG9tQ1nOw
X-ME-Proxy: <xmx:Nwsqa5rZn1D-U6H87DilJLwT0vs3RaTB2JlAZATH0K8bNbfD7hjU-Q>
    <xmx:Nwsqa_7Or-n7P78ULDg7HqDSMNw8Kah7YT6pfPKzZ2KVwuXoShuQzw>
    <xmx:NwsqazIO45OIN7mrV3eWlJOBtw3pfMJbhJ8RoOs12e4geViGbnwYBQ>
    <xmx:Nwsqazl4FUysu4Bgr6hgGDtQwAf3U8-C6Seo7wrdvpdgvvK5LHiaZw>
    <xmx:Nwsqa4I0_74AYzizWdvPSG3fsAiS2SRB3XXmQjz21EBt6UjM6UcUI_v6>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 00:31:27 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	p.zabel@pengutronix.de,
	ogabbay@kernel.org,
	zhangqing@rock-chips.com
Cc: ddrake@baylibre.com,
	royalnet026@gmail.com,
	sidong.yang@furiosa.ai,
	ulf.hansson@oss.qualcomm.com,
	abel.vesa@oss.qualcomm.com,
	sebastian.reichel@collabora.com,
	chaoyi.chen@rock-chips.com,
	shawn.lin@rock-chips.com,
	finley.xiao@rock-chips.com,
	diederik@cknow-tech.com,
	alchark@flipper.net,
	leonard@lausen.nl,
	vlwwwwww@gmail.com,
	jeff.hugo@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v19 7/7] arm64: dts: rockchip: enable the NPU on rk3576-rock-4d
Date: Tue, 22 Dec 2026 18:29:46 +1300
Message-ID: <8e9eb05a52abc8a64ed5becdcb634273ef7d3e40.1797916149.git.gahing@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797916149.git.gahing@gahingwoo.com>
References: <cover.1797916149.git.gahing@gahingwoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_053137_884210_6F4F8F0C 
X-CRM114-Status: GOOD (  10.65  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable both NPU cores and their IOMMUs, and make vdd_npu_s0 the supply
of the NPU power domain.

npu-supply is set because the binding requires it; no driver uses it
yet.

Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
---
 .../boot/dts/rockchip/rk3576-rock-4d.dts      | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576-rock-4d.dts b/arch/arm64/boot/dts/rockchip/rk3576-rock-4d.dts
index f068794e48d4..72b251d396fe 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576-rock-4d.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3576-rock-4d.dts
@@ -722,6 +722,10 @@
 	status = "okay";
 };
 
+&pd_npu {
+	domain-supply = <&vdd_npu_s0>;
+};
+
 &pinctrl {
 	hdmi {
 		hdmi_tx_on_h: hdmi-tx-on-h {
@@ -779,6 +783,24 @@
 	};
 };
 
+&rknn_core_0 {
+	npu-supply = <&vdd_npu_s0>;
+	status = "okay";
+};
+
+&rknn_mmu_0 {
+	status = "okay";
+};
+
+&rknn_core_1 {
+	npu-supply = <&vdd_npu_s0>;
+	status = "okay";
+};
+
+&rknn_mmu_1 {
+	status = "okay";
+};
+
 &sai6 {
 	status = "okay";
 };
-- 
2.43.0


