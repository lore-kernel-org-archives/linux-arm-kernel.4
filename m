Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF37606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 11:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XVVrSxJd;
	dkim=pass (2048-bit key, unprotected) header.d=aurorasilicon.org header.i=@aurorasilicon.org header.a=rsa-sha256 header.s=sig1 header.b=MRT+VxFT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ePLZVaeZYDd3SzEfM7i6Idr4hgy2RQb2reM6Y/hZ+dU=; b=XVVrSxJdravRMS
	0ue8kVX0KNi5tMDASTAynMDsAIMu0AWkFiGPTtEVnftI+0kFKfUqJ6gyCKcOUcqJ/IGz2DxlhNKzs
	Poc4YbZFChAmNHlOLlRl+MGFtz+H/3DXwHscet+pfgmxUw4HYOCjuskvw98ENzuQQOHQuAA/D8eeu
	V1t1R2XFHresfTsWuvk0bOcOV61lXtVMBlIiIRkaPdqezx/2d/FIILjOEQZxe5WDX2bg/rGtETB59
	4vVP6OgSZuu7iaqnMZysCeXuqP0d74D6cADYAp2JxsuMv8ZkMR5LBnwRnnW3NyOaERDuhskN6ogVJ
	ncyaS659/OblED9XaCMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKq9-00000002ufF-0gUh;
	Sat, 12 Dec 2026 11:00:33 +0000
Received: from mr-2006f-snip6-4.eps.apple.com ([2a01:b747:3000:204::37] helo=outbound.mr.icloud.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKpz-00000002uag-2CJZ
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 11:00:26 +0000
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPS id 14E5D1800299;
	Sat, 12 Dec 2026 11:00:19 +0000 (UTC)
X-ICL-RepId: 01a269e9-3185-7b89-8143-7bfa0c70516a
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aurorasilicon.org; s=sig1; t=1797073223; x=1828609223; bh=ePLZVaeZYDd3SzEfM7i6Idr4hgy2RQb2reM6Y/hZ+dU=; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme; b=MRT+VxFTcgUZhD4wNnkR+cbi1vj98dpGXhwLdbsVNXVTu9CpalO4ophnfIzaIxH13ik5jd8i/K3GTOZPbH0BwX4MOfbqt4216JfBP6IHZU1N2JltckqdI1L/MAqEhci6wZ0BS9S8RmVD0a9FfcHfHKLxJF9+dXJEzaoj0vlYtPcPoz32241XXx5025nC9C/AU52xqp5mFcVnC8i3mtFs7q8OIUU548VYFFBLEPFMHgILM3QT5jJDlzi2DHdFVPU1DVMpzDAxw+1B57EDGymNDIkwuX+FHwkkMgMsttdqtU/pFDmU0odf9yrWu8aOdA9YqN4fbMWIgcAm1M1QKEjtzQ==
mail-alias-created-date: 1786334582283
Received: from [100.86.161.70] (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPSA id EF48418001D0;
	Sat, 12 Dec 2026 11:00:16 +0000 (UTC)
From: Ryan Murray <ryan@aurorasilicon.org>
Date: Sat, 12 Dec 2026 22:00:07 +1100
Subject: [PATCH 4/9] arm64: dts: apple: Describe the full UART0 window on
 T8140 and T8142
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-4-54315d7a72ec@aurorasilicon.org>
References: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-0-54315d7a72ec@aurorasilicon.org>
In-Reply-To: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-0-54315d7a72ec@aurorasilicon.org>
To: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neal Gompa <neal@gompa.dev>, asahi@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dj@aurorasilicon.org, 
 Ryan Murray <ryan@aurorasilicon.org>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MyBTYWx0ZWRfX/OliXieyEKYY
 hxPz4Tcb6LUMMm8pG5QFvV9bmoua9lVt6NCnQLQ2d/lnKac1MQk6Ys/N1S5rdLrKKc/a3YL0AT0
 bcG/q7tMO3/fwV3zGoX89iqAwYLHqvI=
X-Proofpoint-GUID: AkbD16cVr3t-KQDDS415sO6pbhs6Pcpf
X-Proofpoint-ORIG-GUID: AkbD16cVr3t-KQDDS415sO6pbhs6Pcpf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MyBTYWx0ZWRfX9BOd1TCjefaY
 CUVy+edjDbnERYDj8C7ig3Rzaqp9gdgUJcNuGnh7IGN7509G+3rC/AJQ+6elmKbViZ7h2WwWK89
 jQQkIhJ29hXm7SjeU59GvMtjlyCFWzuCBvxZV1I2gxKY1wcinsYBh2G72GtSRupzlAPvCHJ0/Wr
 hobwEss6AA03F3Jk6BdRStHzrc9gj2xEdDciXQA/jvPTeTmZmdyn0+8rjQz1mq4rufdKU5oysxV
 nskXJkUM+WtK3khvu3Q096jFy47qWZTkiHKE75F5hxDRIyU0NLV3IPYJ7QBAi9uUHPsSWY3Wozs
 kW6v+9GPZQF1azU7obTOobhXg0+GlGExXWaQfaDMCLpTweHpF6Lp53Dmrre+FA=
X-Authority-Info-Out: v=2.4 cv=NsBE4MdJ c=1 sm=1 tr=0 ts=6b1d2945
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=HyWmBYG6KLImvtiC:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=kibvr5HLtuNvmma_iept:22
 a=NVRLzpS9o0UsCidzZbzm:22 a=CKCxWeCRAAAA:8 a=udSwG9jpmKF8nq_KZq4A:9
 a=QEXdDO2ut3YA:10 a=98DSvwJP-PC3Li7B9DIO:22
X-JNJ: AAAAAAABOpXbOMc23aLw0HtwVrUBJ1JFvysAAbmz5BPbK3dPLtCx4bxuniuhZ+CJn2ElnM
 kpIssUE+rSubiQSNOX9DSho056xBeCDhk0OhQYQOSJmd3pHGX5/eGNAeqKS0fkYkfn3ZsS
 0iDpXm7UFa5CJS+oTY0WuTebzP/8Z8DKOyjB1aip1oFAqkS4j9UbKv4Hvcif73USAdEpsK
 /mf2KH4wQ28efJqBeCUiPov4HG0kcqC1azwaIJMU9dBQeBFx5a5Zp07xxaPjMYwTbJ8r+P
 hhdVgBqrKWhZHrWwiJpoHdseOrnznFNVlYiVzOgND4gmszDIx/jie1f3PQ+fXi8ljykdyl
 QUm+0d7ia+Yeqbgn5/dLfGW1UBIVex80ioYOqIanAk/wGxvKpn8burmdwy6O38O3D6nYTz
 F3VXOHwiN3FO12r19WDLbpiCxLPtyraHkEc1t6gGTdxHUWQ30TOO8rW3+TXA8va0dvfqab
 IOi55RM0n3MovT/WY++w0z2U+etJkF+rGKj8KlElvR72c9up7UtjLpNyDA8qEdX4deD0uV
 RBDiYMH8Q7yD3ozrz55+DiOD8/N+kXRINjb2GM8zU0dj/SHgfAI3WY9D9dshLYzGf7Jm9F
 Rn/euGm0QtjMNNT8n9r46BNw9UfoMZtN5eSkf/yYAHjyWOsIgRmLeWEeyNHOO9jRHLwsJy
 5KIzSLtj+HrqbVT0MWnVCivFFdVksdJoP3qXpSP3h1VDKPXEDjO4h1b0fhVmVbvQxluqKw
 wazXoloBaKIFk6N7t2LCKy/fAvcaIytyulU9yxoHAMVa6sBiW+7F0u7ITFL+AD511KcD91
 WcMvxrS+erCWN2U1owp3MnQZShZ9/Ir9MI1NZX5phbTyIffFgYtAzk6ifnA5aPDVoXfPr7
 p9XS6GRThKuEf06V7gHXU8yg==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_030023_579738_272814B4 
X-CRM114-Status: UNSURE (   8.96  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Apple device trees give UART0 a 16 KiB register range on both
SoCs. Describe the whole resource so that the last three quarters of
the window are accounted for as well.

Signed-off-by: Ryan Murray <ryan@aurorasilicon.org>
---
 arch/arm64/boot/dts/apple/t8140.dtsi | 2 +-
 arch/arm64/boot/dts/apple/t8142.dtsi | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/apple/t8140.dtsi b/arch/arm64/boot/dts/apple/t8140.dtsi
index 8d79c9f8a..091b65df6 100644
--- a/arch/arm64/boot/dts/apple/t8140.dtsi
+++ b/arch/arm64/boot/dts/apple/t8140.dtsi
@@ -341,7 +341,7 @@ i2c2: i2c@385018000 {
 
 		serial0: serial@385200000 {
 			compatible = "apple,s5l-uart";
-			reg = <0x3 0x85200000 0x0 0x1000>;
+			reg = <0x3 0x85200000 0x0 0x4000>;
 			clocks = <&clkref>, <&clkref>;
 			clock-names = "uart", "clk_uart_baud0";
 			interrupt-parent = <&aic>;
diff --git a/arch/arm64/boot/dts/apple/t8142.dtsi b/arch/arm64/boot/dts/apple/t8142.dtsi
index eb0ffc6ea..b331865a6 100644
--- a/arch/arm64/boot/dts/apple/t8142.dtsi
+++ b/arch/arm64/boot/dts/apple/t8142.dtsi
@@ -477,7 +477,7 @@ fpwm0: pwm@3a5040000 {
 
 		serial0: serial@3a5200000 {
 			compatible = "apple,s5l-uart";
-			reg = <0x3 0xa5200000 0x0 0x1000>;
+			reg = <0x3 0xa5200000 0x0 0x4000>;
 
 			clocks = <&clkref>, <&clkref>;
 			clock-names = "uart", "clk_uart_baud0";

-- 
2.56.1


