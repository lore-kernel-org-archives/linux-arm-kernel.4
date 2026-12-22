Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD8D8606A698
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 17:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fVcJP20e;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EWiWX+nM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZOWZTFDe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JNnPNYb0o8MA4RvIZDjjbt0bbiH5PXJyj0+gDCCvHIk=; b=fVcJP20eioaI9Y
	dp7rKwsYck0jgcCWsnv96W7k1E+T354bB1AlFfMJrHjXw790lRm6Uc9EhbrPqOS1Bz7YAJmosjtF3
	NQxJsxsovtQgvi3fftGTyN2lADn9smy4DoFiGPBuPNBptMJjbR6eUsHCwzfgqEfht+a8XN0oJFNg3
	SxUw0reJzqCzAFAi/Jil/Ca7xz5qfK5nOYYdXh/Gqam2EaMIdiAwP+SPA/Ik+ipNeMplmYHstrg2h
	OSr4P6su6ecKFSt9aEoreUhig5yHOMRvlIC27MJqarNoGIT3lrN6Y28qsIYHy/QC5g+xn5XzeMTlc
	r9f0odWRXK66eitCseJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Y3-0000000BCO1-3Qni;
	Tue, 22 Dec 2026 17:21:15 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Y1-0000000BCLw-3ofh
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 17:21:15 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH4hb93034538
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 17:21:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JNnPNYb0o8MA4RvIZDjjbt0bbiH5PXJyj0+gDCCvHIk=; b=EWiWX+nMakiZJ9QS
	P4+tjHo4udk8zLdAlGn7OX1HnRIBjBMZsAMdRrN85yAohapIRJWyx8o/agfe97TG
	AtFRnQCV5qjtlSjt/PFVNvDGGhEVCpo7FTX08ov34gdcj0dMy14JkgsdfzzycjM7
	JIK8o2lHkXfMygfjb/yF/T+3ckTEkO7O97LiW5kycCzX3CCqSoSzzYJPtRjWwSLJ
	wCaVWVJ2+CYB6cbvIA8oqstA/xSPG0J6ym/NH8Kkv9ktSaPCbfLjWxB6X6/ARe/M
	J0ER9L5c3qtJx13pPQt377d8/0S3Kk++Rl/C0bQzAtimWvTAzKzifW79T5HRJYFm
	W4nUlg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr3098g4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 17:21:08 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bbb34bd09aso1069025a91.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 09:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797960068; x=1798564868; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JNnPNYb0o8MA4RvIZDjjbt0bbiH5PXJyj0+gDCCvHIk=;
        b=ZOWZTFDeHbrKGZTRfLr5agr2RJbyKEhQ8nyX3O6UukY56hJxcFdB1U6lE9LlGJZuM6
         wfzf1NGdMOtnLD9z6z+1mia4oiWjkPgt4U6/C63CL70i96juqWsr7Y1fQy4u0sYbrFt6
         qzSkGJ6A8ANkHfJVtJuWks0PosGdm4cWgscQO64X2jvBD/wOjgULEI/Uq/+w7TGiDjil
         GSNocwGmF70p4Wyqzq6TkXcgPdWAPnPe4K03B6WfW0dOVaGzEf9DJ7JD02zJxrrXRChO
         yErqQeeng2UoCNG6R6LIzFnS7JZRDJAblVw/pEM9+A57N9JklnQ0Ts8CPWyeJLPtC+hk
         iUYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960068; x=1798564868;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JNnPNYb0o8MA4RvIZDjjbt0bbiH5PXJyj0+gDCCvHIk=;
        b=WYqhaRAAXW8qDZ86tlP+N2YtINakBlqR6gVW+v1GdbJyNwsh0lFIGZUtyPHPCclrNJ
         UuTfNzdHseBSYovzCR4qq/XDK7hz/RTDu0fBPVBqpVmbVA89b7BQ4p60bU+2WUU41jTY
         LsApSk0OA8hLxTFl4WJe2aUwm4NR63NmQBsTnXx2ps6f2AeOYZFJw5CM9eV/wXt2Bdkf
         YwKt6QRTcA16kKeG9pbcAJ8xLliyrhpZPDdvPm2RVnKHlhjMb2J3TEehgx0zHVq48RfA
         zr4mrwlYDuco9kjokvg5GuKFsVp0E+3ch658z1XCqYqKCjrOhk5hblmmOiIbGR6+H/fp
         TZUA==
X-Forwarded-Encrypted: i=1; AL+hErE3xRA9AQi79jD2QkHOg6XHtAUX29CkJ53Wd5VgHfmYfHIt4hPO0Y1S+le78qulF/BK4sd9+U/e5ih7sP/zCgcs@lists.infradead.org
X-Gm-Message-State: AB4q+uHTI0IJPsc1sZVjRW7BISeJczb3p6zc/p37n2oPRp1BcIFlzwJS
	szqXaqMXGMBC2bzME2bEpTFdpLI3YOaUDaB2ERh1KBFlF7V8LIUFi4riLFrmVfFbuvjStrgwOqJ
	uwGiR/FinabNRtGY2YaWiSkfAdHR5Hjlo5iCZpZhX/SueNWKQ4eijSVnoUIAaZ1BZrw4vhYY0f0
	uRSQ==
X-Gm-Gg: AZFdTZcE4b8mw1Gf4auGC98dXJNvAuYlQBrZOiloKLa5V9CtijrqmY7rGgqDpYVDIwb
	BKaQAdO2xAlE1KPnPFuMNdSqYOHczthMq8cTvn73WC6/TRi0vBDle13kKZGLE/oEvXG8dldASpn
	D0BvutOnI/ICvFyTZvFhJev8sNigEBzFqnlALXtrx+h78UvEps+bvr1el+PFkbZ04c16ottTaeC
	wgNRyATQyNDRPOUU7X8bfhBN+blZRC6VA6NexEr9G0VwNNLFOcUivwIZHGfEHYg1fvgH0keafdf
	e29gr7Obz2MCFyFJQpl/13KQMO1cXPV+Y9fhbvRzgH3HpTDpejnEQ9evW8sDZEdWfSaU7FWHNbi
	9U2ahpBY07n/iv+LFYYrKlw99+Sq1HiGxXEHogJiSzfXGa3vQhXVqHtpMqIpbAMRitizZ9+l1KC
	03MuIyAETH4gMuHA==
X-Received: by 2002:a17:90a:ae15:b0:3b9:b9e6:9915 with SMTP id 98e67ed59e1d1-3bbbb7d5402mr1872349a91.54.1797960067661;
        Tue, 22 Dec 2026 09:21:07 -0800 (PST)
X-Received: by 2002:a17:90a:ae15:b0:3b9:b9e6:9915 with SMTP id 98e67ed59e1d1-3bbbb7d5402mr1872311a91.54.1797960067016;
        Tue, 22 Dec 2026 09:21:07 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm14187433a91.17.2026.12.22.09.20.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:21:06 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:49:49 +0530
Subject: [PATCH RFC net-next v2 03/11] net: pcs: xpcs: separate platform
 data from device identity
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-qcom_xpcs_nord_emac-v2-3-8c0578d96f8a@oss.qualcomm.com>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797960026; l=2125;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=ezvSNGbK5oVVKlDsFCBkCR9VkFIj0YPQZ/pArX7EMUs=;
 b=qjyD97E0nCqssaz66qHpbqs0GQG+0qqo6zsKNflFjdRT+lsUJs/u8riZWQkUwq+AZVAbchfql
 EUteK/kMpxUBA5DBays21S23nVTtz/eM+/uncQqnevn8C2QxJznea6A
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-ORIG-GUID: AfQaDGDRgH7dFYE5iKNDlGmdjQv52za6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfXxuRRjuZ9iLoR
 qhojshfY+rSWhU67Q4A24PX7UKwsUaIfL4gzQAX5VJc1mwmAv6l58Exq5NApFWFYPBYn8lgpudT
 SMX24xdsT5zF/h1/RXX5dyQTW7Wa5e8=
X-Proofpoint-GUID: AfQaDGDRgH7dFYE5iKNDlGmdjQv52za6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfXx/irsoHRSjUT
 fMK2IYciZgdTHN7pgNIOGCYqfDb4sFUUThWFOSckLrqSrsx49m7lNY/t/kIji7NegMre/ZgsVS5
 yNxHDDS0tkyLKRAwS4iCEGbmhj/h5BSU5TCqLxTLh4MuZhhxXTZQqNFTzVSUEDC1owrQ0KQWuY7
 U4IsWkfqbDQIyiV7C9IRZDboR8Bu455L9H/0PyOWynaiXs31jp97pgiigWtkWdnqiEKXnM2oSgL
 jArtPF+ntlYdQM0+EhC59FKTg7ptd3yJUaPEhImBg2neLJdsYqqie5inztEB5wF1xAcu0j/mkOP
 R3kI8blb7xmoOzFX8OI4zHMb4eVWQWdFRt3D7LZ+VPEFD6Q19hMJgQZ27CQfVaLPAKeIF/YwV3S
 j/luwcK6B4iSms7Tc7KZk6zQOs5VZ1ITP7n/pLXvYf8rvno6B/leMFeuJ7MrppzlnGFXu848ZwF
 9YpOYxm2prKJm6Mn5UA==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2ab184 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=6CRklW3AbHPCHm2wk4YA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220053
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_092113_944866_A0485D91 
X-CRM114-Status: GOOD (  18.48  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow platform XPCS drivers to provide platform-specific flags
separately from the PCS and PMA device identity.

The Qualcomm XPCS driver will use this to select Clause 37 USXGMII
instead of the existing Clause 73 implementation.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 drivers/net/pcs/pcs-xpcs.c | 10 ++++++----
 drivers/net/pcs/pcs-xpcs.h | 10 +++++++++-
 2 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/net/pcs/pcs-xpcs.c b/drivers/net/pcs/pcs-xpcs.c
index 34307fe689a7..3ecba4c57a9a 100644
--- a/drivers/net/pcs/pcs-xpcs.c
+++ b/drivers/net/pcs/pcs-xpcs.c
@@ -1597,14 +1597,16 @@ static void xpcs_clear_clks(struct dw_xpcs *xpcs)
 
 static int xpcs_init_id(struct dw_xpcs *xpcs)
 {
-	const struct dw_xpcs_info *info;
+	const struct dw_xpcs_platform_data *pdata;
 
-	info = dev_get_platdata(&xpcs->mdiodev->dev);
-	if (!info) {
+	pdata = dev_get_platdata(&xpcs->mdiodev->dev);
+	if (!pdata) {
 		xpcs->info.pcs = DW_XPCS_ID_NATIVE;
 		xpcs->info.pma = DW_XPCS_PMA_ID_NATIVE;
+		xpcs->flags = 0;
 	} else {
-		xpcs->info = *info;
+		xpcs->info = pdata->info;
+		xpcs->flags = pdata->flags;
 	}
 
 	return xpcs_identify(xpcs);
diff --git a/drivers/net/pcs/pcs-xpcs.h b/drivers/net/pcs/pcs-xpcs.h
index 929fa238445e..bd99de569833 100644
--- a/drivers/net/pcs/pcs-xpcs.h
+++ b/drivers/net/pcs/pcs-xpcs.h
@@ -94,8 +94,15 @@
 #define DW_VR_MII_DIG_CTRL2_TX_POL_INV		BIT(4)
 #define DW_VR_MII_DIG_CTRL2_RX_POL_INV		BIT(0)
 
+struct dw_xpcs_platform_data {
+	struct dw_xpcs_info info;
+	unsigned long flags;
+};
+
 #define DW_XPCS_INFO_DECLARE(_name, _pcs, _pma)				\
-	static const struct dw_xpcs_info _name = { .pcs = _pcs, .pma = _pma }
+	static const struct dw_xpcs_platform_data _name = {		\
+		.info = { .pcs = _pcs, .pma = _pma },			\
+	}
 
 struct dw_xpcs_desc;
 
@@ -107,6 +114,7 @@ enum dw_xpcs_clock {
 
 struct dw_xpcs {
 	struct dw_xpcs_info info;
+	unsigned long flags;
 	const struct dw_xpcs_desc *desc;
 	struct mdio_device *mdiodev;
 	struct clk_bulk_data clks[DW_XPCS_NUM_CLKS];

-- 
2.34.1


