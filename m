Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9802A606A68D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 18:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M8Pe7HH2;
	dkim=pass (2048-bit key, unprotected) header.d=matheusmbar.com header.i=@matheusmbar.com header.a=rsa-sha256 header.s=fm3 header.b=SjOMqopn;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=UlId1hBZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=b0mt48k57WJcAc60aMEiHVJ/0nBO9A2jNegVDAfweps=; b=M8Pe7HH2abu4t7kErq84P34QUc
	CKJHkxqXY5G7vDK+/hyKlJY5obJOy/crnY+dzKdYjCTX+Cc6FWSv76XQ1i9lTATS8TP5ZKU3FM1nB
	QSD1FLUbH4ycE4c4bzFwMY1CFH3phCy5jvacD27E42ggvotPXSE+UstfIIeJnJBAF4lnTCtNImF7C
	97+7KGgIay4JvXkUI5HYW4MiUYEmQKa3r//FnjN8/wkbO3yo2gjz8tWxCzBwa30ZdM+Eq9kdqdcjO
	1suxsaJ5KSrZthbdqr+vMwLfF299PYV/NbD/RFUKG1HCUBhLefQio2fHoV6G1vd2qi0EjsYeJO2g6
	QA+OBewg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmTs-0000000C0sC-3gIA;
	Wed, 02 Dec 2026 15:42:52 +0000
Received: from fhigh-a4-smtp.messagingengine.com ([103.168.172.155])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmTo-0000000C0rg-1IIY
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 15:42:50 +0000
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 360DC14000B2
	for <linux-arm-kernel@lists.infradead.org>; Wed,  2 Dec 2026 10:42:45 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Wed, 02 Dec 2026 10:42:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=matheusmbar.com;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:message-id:mime-version
	:reply-to:subject:subject:to:to; s=fm3; t=1796226165; x=
	1796312565; bh=b0mt48k57WJcAc60aMEiHVJ/0nBO9A2jNegVDAfweps=; b=S
	jOMqopnsst5NsZowVkz5YtPds4sORq7EANI53gqNFPyaeuJKVsIh6Ay/FLr0yq4c
	SDeq2kLZrySW/XLIl5c/dQ+mIjZVRduK8UhNAlDOTBdzAFZOPQi0UOyIaC6PSLur
	s/nzHaQj52ZQQJq6FXQ/bfIs9FruE/tIes9aoIqmUTQkaKmUb3IWhcisl02m0lGT
	sD5f3qOGFdJooJOUn/UK7bbzBhlmrzYoVJf92/5cnnoPQPkmeglmjEcMeIdioUG+
	mDPtbfC35Wu586/qDpkFfspxIUw254jPaLTkipjauy+SZAaoUDOFTx/nvkC7s2iy
	s2dqoWWglnThnqymSCzxA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm3; t=1796226165; x=1796312565; bh=b0mt48k57WJcAc60aMEiHVJ/0nBO
	9A2jNegVDAfweps=; b=UlId1hBZlzB0mQHjIgGsOIQkw2VLKteW62aRWocT5aHe
	zuHU6/ae6nF2aYGVUpTZEAa5KbaxY29HNBKb/t5T4k5cM5fw+0PLaBpmDwmF+ZuE
	8MwJdO/P+BabQ1cj11dJbM70ZVyk7WirfMgXkKy/slPu5vEo3TIi+SLlSMhXLfxX
	eQMUwPjRV7+dhNl7Behgv3FAPMVD3KVFeS9C03XvgQp5T721xOEpJKvMPKXumDh1
	nx5y+5zrSQHSCyPPsMYY1irDgznbxaLWhgoOFjiy+3/OmRouaSlvUP+x1PmnHo2m
	i+zlW6LDPuSBCbJUt9AF2ek2L1dFrs8kJm4jIIj6uA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=matheusmbar.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796226165; d=matheusmbar.com;
	mf=PGNvZGVAbWF0aGV1c21iYXIuY29tPg==;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:OFO1/8d7boGeuCGx6xzfkT44hocnpaLn7d7LrEnWSEo1YYf
	sgn3dYsE8LDk6bqkdcgDdPM6lbSNE0CnfOS+Llcv8ZAMqfmo6dMCK58gpw/7djiO
	GgF529Wrb1k+PJXe1GAO8FG+QwfW6sl4lTFwH65KGjFuAsrA6dFD3kfn8d+G0Zmn
	Sx6rLjOwhYaHf7pvozmBPovNa5J3CUQUgTGZA5zSzqv16O9CGuHMCoaR2DQPGZ79
	qlaZ+pP7CyXjDBWo4hM8ZXErrrRrxhE8mnnylC2xFGEE25+Vs4USSHtEY/Lcw4mY
	4nQnrBg1LUQwU/rgyNq96ksCcEtP3VDm6UGZ9lw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:7K4qn9xo/2zzjj6tp9uebSxexLH1KiP7X8olR5sI70s=:d49TJ4aaNnAkD0QgTuB8G1udcUGLt3T1UM9rzmJBDbk=;
X-ME-Sender: <xms:dTwQa1BeipWuuT05l5Q3i9C_UMzAjcTs9UqunUKiPP_GRXcKJrVSqw>
    <xme:dTwQa_baSkVRfletlF10EK6OwNs9Ib73eebxfYfANrkFcLymGqO2rWUosjLI55PMV
    ok0xaVd-FNuhLuRN27Hx5f0bRgGpuYOK6eyVooHk0D__zIlvK_AfBw>
X-ME-Received: <xmr:dTwQa9lZK8AQ80Vpeo2LA1lGhuzXMAp-9qgUm9EyT_PcAU3QC_FVAcGPSnJ8lKA>
X-ME-Proxy-Cause: dmFkZTEyzMmJUFUweUXbCW9XfgmHjAu3yxgdY0QRC89qjf73Rm0XVT5BEjxgyZk25dr0D6
    8bWw54Rlrn0sgehgLe6v7G2qFrd1LDT7oXqoMI1je5/IYJoXFbqk2pD8ay2rNcd9nwwbYO
    QJKPn92ZBNNUyVGwzXpBjxMfhzurMsuU+ELSMgaUNmQ2GWYnqhcMbHOScH+tZ4Z5t52Yr1
    v9gz69LI7G6Xjih4a1mVmMtVmVIJ1JT/n4UY/sBBP7OlTgE+QumqnyMqVJRbPKEaNH5qqi
    xL1KMrRWHBaeBv+bsp9SU+pIN4M08yw9zSIRGPE995aZ/LMchuzhw6zG56PTYSrWWq72Sy
    tngO9MNtBMTgW1JCFcXNz/DQRhRo2A5gV1zzi93IwH6dzT9JyLWmsZSjnh95z5uuBC6Ju5
    Q73s1wlpV0zemT1C4FY3vrNsl8DYpnoPGa/LPDdSu/Z2KyVXd5o+k/8SGmAWqSByYqLKXE
    ywFbHud0z3m+cD8ZEHOB95Yk5RhtZVNr5pF2cAKUEUhMBS6HaMLk39kM5UuvC6RnyqrBxv
    ZongIcwYFJ1DImJVneQ0qnj1x60Eg62G0GnNqJqZh2g9J1cxR6qC8qJZxiZW8G4sgG4fKp
    MEb0w8vbwIC6dKjFKsw4e65m3IG4szfIYDAb2E/nDkzWeghdBLJA9bjEcaCw
X-ME-Proxy: <xmx:dTwQa0qia4SieS6pnU8xCmln9BFk4f0FCRweJGrK1fUS-lsGmn15bg>
    <xmx:dTwQa_DOK6YDFzL8CyYVNoP52cWzAiEVjIwuq2KTPOwNSD4FHO1OHw>
    <xmx:dTwQa3H5gDSLsBEHlWLk3kX3bIZ3NZt8lNZOxTFzxgP3o_Z6nRRS1A>
    <xmx:dTwQa51RvHM4_95ODqftyaJaNwmfw0vtU9u462rn3_WM8hGBu6snNQ>
    <xmx:dTwQa08wt-1lkKv0oRi0vpCYrz_lodn0Me0WxmKW2--M0kLrAh-vuO9t>
Feedback-ID: i91de4862:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 10:42:35 -0500 (EST)
From: Matheus Barbosa <code@matheusmbar.com>
Subject: [PATCH 0/4] arm64: dts: ti: k3-am69-aquila: Add Lotus carrier
 board
Date: Wed, 02 Dec 2026 12:42:17 -0300
Message-Id: <20261202-am69-aquila-v1-0-b0cc598db8e1@toradex.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQyMT3cRcM0vdxMLSzJxEXQsLQwsjQ/PkpFQLQyWgjoKi1LTMCrBp0bG
 1tQA/w0LCXQAAAA==
X-Change-ID: 20261124-am69-aquila-8818217cbe81
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Matheus Barbosa <matheus.barbosa@toradex.com>, 
 Leonardo Costa <leonardo.costa@toradex.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796226155; l=2760;
 i=matheus.barbosa@toradex.com; s=20261126; h=from:subject:message-id;
 bh=d49TJ4aaNnAkD0QgTuB8G1udcUGLt3T1UM9rzmJBDbk=;
 b=1XMDbY04F8UjG/KkDEE0IH+J1+FaFwSLP88pTlg2m5aY6m5nWb0rywRy4+QeoUCbOgGGBfYMj
 V0m/01HpJR1Cc+Nynx7CXgM+trbAne3p/4/m7DHNFEF+cJnax86hI8E
X-Developer-Key: i=matheus.barbosa@toradex.com; a=ed25519;
 pk=nbRbrhyVEeV4PdOEJwdbmmXZlxYfdmLcWcWWHCJsIbQ=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_074248_795147_3ADC1682 
X-CRM114-Status: GOOD (  12.37  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add Lotus Carrier Board mated with Aquila AM69.

This patch series adds support for the Lotus Carrier Board with the
Toradex Aquila AM69 SoM. Lotus is a carrier board for the Aquila family
featuring a small form factor (Nano-ITX 120mm x 120mm) and built for
volume production.

The board features:

- 1x 1Gbit/s Ethernet
- 1x 10Gbit/s SFP+ cage
- 2x RS-485 (Isolated and Non-Isolated)
- 4x CAN (3x Non-Isolated, 1x Isolated)
- 3x isolated digital I/O
- 1x CSI
- 1x DSI
- 1x TPM 2.0 chip
- 1x microSD slot
- 1x USB-C DRP
- 1x USB 3 hub
- DisplayPort through a Mini DP connector
- 1x M.2 Key-B slot with USB / SIM card connector for a modem
- 1x M.2 Key-M slot for NVMe SSD

The SFP+ cage connects to the J784S4 CPSW port 2, on SERDES2 lane 3.
On the SoC side, this port is capable of 10 Gbit/s (10GBASE-R/XFI),
as documented in the AM69x Processors Datasheet (SPRSP92C), Device
Comparison table.

Driver support for 10GBASE-R in am65-cpsw-nuss and phy-gmii-sel is under
review on netdev [1].

The series does not depend on it at build time and can be merged as is.
Until the driver support lands, only the SFP+ port stays down; the rest
of the board works. Once it lands, the SFP+ port works with no DT change.

Additionally, this series adds pinctrl groups to the Aquila AM69 SoM
dtsi, muxing the I2S_1 and PWM_4_DP pins to their GPIO functions. On
Lotus, these pins carry the SFP+ low-speed control and status signals
and one of the isolated digital I/O readback signals.

Finally, it adds the aquila_adc label so the carrier board device trees
can reference it as an IIO channel provider (e.g. through io-channels in
voltage-divider nodes to measure Lotus board power rails).

Link: https://lore.kernel.org/all/20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com/ [1]
Link: https://www.toradex.com/computer-on-modules/aquila-arm-family/ti-am69
Link: https://www.toradex.com/products/carrier-board/lotus

---
Matheus Barbosa (4):
      dt-bindings: arm: ti: Add Aquila AM69 with Lotus board
      arm64: dts: ti: k3-am69-aquila: Add GPIO pingroups for the Lotus Carrier Board
      arm64: dts: ti: k3-am69-aquila: Add label to ADC node
      arm64: dts: ti: k3-am69-aquila: Add Lotus carrier board

 Documentation/devicetree/bindings/arm/ti/k3.yaml |   1 +
 arch/arm64/boot/dts/ti/Makefile                  |   1 +
 arch/arm64/boot/dts/ti/k3-am69-aquila-lotus.dts  | 566 +++++++++++++++++++++++
 arch/arm64/boot/dts/ti/k3-am69-aquila.dtsi       |  44 +-
 4 files changed, 611 insertions(+), 1 deletion(-)
---
base-commit: 451ff5cb486adb50d889e2884f811dc27aa9a43c
change-id: 20261124-am69-aquila-8818217cbe81

Best regards,
-- 
Matheus Barbosa <matheus.barbosa@toradex.com>


