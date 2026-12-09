Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A51DF606A687
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:09:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tNgWQlZa;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kmfyiUEm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A6FMVUaF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xleaaq6Z4X6yUQYBshyPNV3wIbHOcBAae2aEzTlprKg=; b=tNgWQlZaDy9lsd
	oh8YXs2RUbsSKA/fvwslf+zaucLzOyNHU6qaCr+8D9BL75TE1EpLvp01DwM4jOmLflG+28ExF87fv
	d6FGOyGXqtTJBeoMnAnpttg0llzEpR3HrC9Ie35kRUCCTW2zkQBOxvBSEG4XrkgNpoqh6kKUkirt8
	/2GPBToyWXpXfdRGLprg4JxwWZ6/+wHcHLc5tuZF++33IgB54V/H7gOiRPmJ2De/2gjL9dDR2W6nZ
	QGh+9QyP+MPOe5YmS21XV/qVqk4X5knKPzuBhj3D8TRtYR6K+67zzsf3XzPzfuW8IBcdBUqBPEOw0
	gehB2IAZmd6Aa60dRL/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJHv-0000000CNyI-2HcN;
	Wed, 09 Dec 2026 15:08:59 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJHs-0000000CNwb-1V2u
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:08:58 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASSbU3665761
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 15:08:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xleaaq6Z4X6yUQYBshyPNV3wIbHOcBAae2aEzTlprKg=; b=kmfyiUEmbQcTHX6Y
	OthA95g5FIgo0mb1o0EOTKO6Tr3xng1RgEvJPR2AgEgoIFeiIoyvkkVUcKPG41Ou
	yirAoZMkANKMHxr9+mM87bs1+FOZL72mV6Ge0L+vxGLOlDSJsTr0ddwjyBU6sOEr
	PPDTS2mQZcSAILUastT/AOmj3UUJ72Xzn+F5+AsTsVXTlyMxprS7YTZSnlB11hxQ
	6TgvAEHRjThMzMobwOB1tI8Q0GGJLDw9UAuPbTozOzTKxl7mz3enMGoDakCUgueQ
	QCOZpxVSfAvsZFE4zEXKFH5imjoYFgY4RUjskZaKNh48BpHrGpkQzHqgs1lsGdx9
	xy9PxA==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9ab7q5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 15:08:55 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67994010b21so1585695d50.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 07:08:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828935; x=1797433735; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xleaaq6Z4X6yUQYBshyPNV3wIbHOcBAae2aEzTlprKg=;
        b=A6FMVUaFQyoZ5hN/SYBVRS2fRbHO7oZCVmF39XhuKumhyjyQQw0ytDHRRmxEaG4xM/
         bUMXFIiXdEDR8RUf96choqr+RPcLdKuhGuC/s56ksoxyLShul1X3aZZxRUuR2f4PCr5u
         xg1s45S9esdqhYDQ/DlVY0z5YMqorid17wKSXn51EjX9kiwcME82az2KK6TYqRjvUjjp
         +/EOwgIASwWPbS5V4G7VJ+HlfLpuVT5JoxT32KsQnULG+euzX6iBDnbKwqBLh+rLAl1Z
         2Byr8apnPZDSFf8Jk77+uh+lw4NBBt2lOAX0XMpkOAaW0eEkblpB5WB4esU4Z0L0rN62
         nX5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828935; x=1797433735;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xleaaq6Z4X6yUQYBshyPNV3wIbHOcBAae2aEzTlprKg=;
        b=snaaKZjAzbKlPIwBxYM14TXtbCN7Zy0YwxCiTndbxzFZlHuRS+sY8VT612goEUqF8x
         aI2x/HN+owbpky92f9zbxVWayW+4r9cSCplW5ct6SLjliqjCz0DLqKxQuohabN/2IgJx
         4cSo3Rt1Vev5iHPn9r0OTWplJSXGL6+aYFxcVkSaoIHbsQUh2ls8DeTxIB74DCMLhfPg
         onTue4f+I38+gtocBfftT3lOfjkFsfVxEEi3DcZXOgYJhq4fas44GCm9Fbc1sHaSaWXZ
         5Jz9SRDYhSdeeWnJJj1Vf8mgZHocSprMM0u99Z2EMVpj5xZMaguNFRyqxuQ69XpnoSBD
         gl8Q==
X-Forwarded-Encrypted: i=1; AL+hErHO6d4AR6UDQQ1Os0Kfcdttq61dHTFCkCMsiWaRNn2x/7PrHakch3149UbEJP2Z1fZW4D2iDmllSB4UEBUqjStJ@lists.infradead.org
X-Gm-Message-State: APuU4Z8ZkN5eUhCPdQBQdiKFER0V+O1JVamegx0iYTG1awQxYfUjPWBM
	6BhkMX8yrewfhurd6+pnDD1r+LLpTbY+aACBZDK/Lf1OiA/4cXy8C1ydyvpaBOLvZzZ63J8343L
	dSz+Jwi9S/VwH66H8Y7/oGt46m5kh0pdTiVKbZHqlWfRca1MPhoGx99DAgeQt++5p5/fTck45da
	rxNA==
X-Gm-Gg: AZFdTZd3niVQOlaMbqLxHI1eQgBkttIU9W5zhrSGnrRRBmcKymu78tVEEffNOv64CUn
	y8Nit1yV6T0VxCuYdvaLDzkBgyshjA3anhCJ85IRi9yW+tjOf2XXuzNLpEFEPgcR8xhBJCrShpk
	iKlMR3ljsSjfpY4Y5w1JlQGj8HjbuwZPk2AERPAw0mwXyMlw6LCAaWVR7PWyffhvuSTD/L6qYIk
	2D/L7j+sw6OFp2AE5Nqq6RKkeC8GMmp8woEIjHmisSdckeUNFnBeoQ3qQzHIjpyGaG1k1j/YBC9
	kb2wfkR05D5UuZ0p4d6UxKawNsEI7W1Rpb2jjMbN1Kzrovkafd8s4xc2muWABTn4FrITLYg0zr9
	LVNiBT40O1Ug7+aAta3rRYYnqi19QiO7Iw7jz0BfaV3NCeU0XWEBjuukqaA7TeQ9n6L27qLrKg6
	ZVJQSaQZLY5ZFKVVWB+MY8WQ8bT3UHXlRBFXR8p0US59p23LO8AGnuxc8I633sdyE=
X-Received: by 2002:a05:690e:e82:b0:67d:ac2c:3ffb with SMTP id 956f58d0204a3-6802db242f8mr1283984d50.96.1796828934626;
        Wed, 09 Dec 2026 07:08:54 -0800 (PST)
X-Received: by 2002:a05:690e:e82:b0:67d:ac2c:3ffb with SMTP id 956f58d0204a3-6802db242f8mr1283955d50.96.1796828933996;
        Wed, 09 Dec 2026 07:08:53 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.08.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:08:49 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:08:33 +0100
Subject: [PATCH v25 01/11] dmaengine: qcom: bam_dma: Extend the driver's
 device match data
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-qcom-qce-cmd-descr-v25-1-06fa78ed43f7@oss.qualcomm.com>
References: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Udit Tiwari <quic_utiwari@quicinc.com>,
        Md Sadre Alam <mdalam@qti.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Stephan Gerhold <stephan.gerhold@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Peter Ujfalusi <peter.ujfalusi@gmail.com>,
        Michal Simek <michal.simek@amd.com>, Frank Li <Frank.Li@kernel.org>,
        Andy Gross <agross@codeaurora.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Vignesh Raghavendra <vigneshr@ti.com>
Cc: dmaengine@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        brgl@kernel.org, Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4322;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=H2PdRnWK9XUkAwZ9LD4RzCxCUNTWA6733a5CwvYMmRA=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW78IXASweGoE5QvbFrl6CGO0PAZrepevxVu0
 3jtV0mSq/aJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/AAKCRAFnS7L/zaE
 w8TGEACe1EXSdTHM3lJfNjeAkR1L+ACETAJHO4sX5bTk3uTA+Frb9YU1Aq9BpxbrUqcMkiXz8mP
 lnV8e5ghdaQ7fzY3FxW5keZ7DNhRNc6qNAqLwPqfhxyaouSYwzadmfBSJ36gaVUQ8uI9b8YgiHy
 e8t2tBXGb31/beck78NSA1Mk6+ledVKj5GzyqtrCQnuMUWYQj711YveAb9O1i/zt7+Xi3hvHCGR
 QKuwox4ZUnBjF20GU7oHKFvKgUMQ6Viy8MFv2haabS4LXcvog5Iz7w8jxvfWABEbZbSNDnZhOna
 yHPMytyhZlkY9gKjKIgOCS2Gy9p14ydjB9xLXIGc4/11MPyIQaQKHcdjIItmfQswGnFBa0Avn9o
 BODWo86vnFdzQCcPv3dQU3Cl2PfN48KA7SoAZVJNbPAGyj2E/XtXmGWhpevCr2e4zs8FDm4TX/z
 71EeoBBXWIfRXSM3BZ/39vMGl0L3fo37dNttl8jId+/u1bEQeYR++HPMm2Jzpfcl5nlbDxUtQo5
 Mf9JcV+CtsHQZhYLvyYDeMKKQ81VNiyID95yamRAOCmLev4vIkaGHH0Rvc2kX5GOQevxy+/0t77
 CGoR8RrFeoZx48+QIhD8yGewmFH3lz5xzC6Pe5FUO3K+S2hYdsXEe2Zh+pEJIWOLC3zHgjKG0UG
 UDyDZY5/FYXbJug==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b196f07 cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=ioP1PY9e4_dTeLeN8ycA:9 a=QEXdDO2ut3YA:10
 a=yHXA93iunegOHmWoMUFd:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: jtGu0QB3iLOrRA__yMvgJDyMQaSOVtvC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXxkW+ahmCbEWH
 0lEhbv4399/l+hdPtLvsc/QxF67tIVaulsMzppPJCXfPLJ+aB/peQq1FUdIW5wDkf7Cpoa7hnhN
 JyYqDO1am0TKQxWmiBSC7wR1W2de6aDsh8/4vS90467zE2DNz8kfXAcqSFmQQZHL7eJ3CZd1POR
 VjhFrhoB6UuKhzE8XoZPtF/ZeTFZ2nli0uo93TxTY2ovTlMYEmtaAUM3+FcMVEv8/gOW9t2EZ2r
 gIqSjSgJWTkvemAPUEIz+OJR/vKUPXyCiSdmV7rGd0Q/NmeOwnHdB/soAQHKEfS5m31B0ChpyqV
 bR/CY4p4sikvyxuqB+vRV26EdwzasEruS240mQrBqmOHyL4hE1HPHLkt1QU2/VHc18a6qmfaA6p
 Z3VBdvhkK9t7ZLlobcrk17C2BhR3Am0Vp6XiOSFjT89Xk9IVI2sY12seIcRj+eHjwou/4Ts5pdN
 jEVO1Sb1n6XzB63HMpQ==
X-Proofpoint-GUID: jtGu0QB3iLOrRA__yMvgJDyMQaSOVtvC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXyo9UxJgQKasI
 9Md/GJOo9oS3ibgH6hUF6ImMfD1YAZuJor3aSRK/Fg3LrcJSRVGH8KvrXUFOKSu1GrPVnIFaCUu
 I95Dj4Wxb22rI3r75/KHWDArIZgCLL0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_070857_728658_AA8B5D72 
X-CRM114-Status: GOOD (  18.52  )
X-Spam-Score: -1.5 (-)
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

In preparation for supporting the pipe locking feature flag, extend the
amount of information we can carry in device match data: create a
separate structure and make the register information one of its fields.
This way, in subsequent patches, it will be just a matter of adding a
new field to the device data.

Reviewed-by: Dmitry Baryshkov <lumag@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/dma/qcom/bam_dma.c | 34 +++++++++++++++++++++++++++-------
 1 file changed, 27 insertions(+), 7 deletions(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index 823b92099bcca95170d260602a4d84938c2701c2..5f213cfeb036c505f6826ff36bd9cf0d7215d4de 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -112,6 +112,10 @@ struct reg_offset_data {
 	unsigned int pipe_mult, evnt_mult, ee_mult;
 };
 
+struct bam_device_data {
+	const struct reg_offset_data *reg_info;
+};
+
 static const struct reg_offset_data bam_v1_3_reg_info[] = {
 	[BAM_CTRL]		= { 0x0F80, 0x00, 0x00, 0x00 },
 	[BAM_REVISION]		= { 0x0F84, 0x00, 0x00, 0x00 },
@@ -141,6 +145,10 @@ static const struct reg_offset_data bam_v1_3_reg_info[] = {
 	[BAM_P_FIFO_SIZES]	= { 0x1020, 0x00, 0x40, 0x00 },
 };
 
+static const struct bam_device_data bam_v1_3_data = {
+	.reg_info = bam_v1_3_reg_info,
+};
+
 static const struct reg_offset_data bam_v1_4_reg_info[] = {
 	[BAM_CTRL]		= { 0x0000, 0x00, 0x00, 0x00 },
 	[BAM_REVISION]		= { 0x0004, 0x00, 0x00, 0x00 },
@@ -170,6 +178,10 @@ static const struct reg_offset_data bam_v1_4_reg_info[] = {
 	[BAM_P_FIFO_SIZES]	= { 0x1820, 0x00, 0x1000, 0x00 },
 };
 
+static const struct bam_device_data bam_v1_4_data = {
+	.reg_info = bam_v1_4_reg_info,
+};
+
 static const struct reg_offset_data bam_v1_7_reg_info[] = {
 	[BAM_CTRL]		= { 0x00000, 0x00, 0x00, 0x00 },
 	[BAM_REVISION]		= { 0x01000, 0x00, 0x00, 0x00 },
@@ -199,6 +211,10 @@ static const struct reg_offset_data bam_v1_7_reg_info[] = {
 	[BAM_P_FIFO_SIZES]	= { 0x13820, 0x00, 0x1000, 0x00 },
 };
 
+static const struct bam_device_data bam_v1_7_data = {
+	.reg_info = bam_v1_7_reg_info,
+};
+
 static const struct reg_offset_data bam_v2_0_reg_info[] = {
 	[BAM_CTRL]		= { 0x0000, 0x00, 0x00, 0x00 },
 	[BAM_REVISION]		= { 0x1000, 0x00, 0x00, 0x00 },
@@ -228,6 +244,10 @@ static const struct reg_offset_data bam_v2_0_reg_info[] = {
 	[BAM_P_FIFO_SIZES]	= { 0xC820, 0x00, 0x1000, 0x00 },
 };
 
+static const struct bam_device_data bam_v2_0_data = {
+	.reg_info = bam_v2_0_reg_info,
+};
+
 /* BAM CTRL */
 #define BAM_SW_RST			BIT(0)
 #define BAM_EN				BIT(1)
@@ -421,7 +441,7 @@ struct bam_device {
 	bool powered_remotely;
 	u32 active_channels;
 
-	const struct reg_offset_data *layout;
+	const struct bam_device_data *dev_data;
 
 	struct clk *bamclk;
 	int irq;
@@ -439,7 +459,7 @@ struct bam_device {
 static inline void __iomem *bam_addr(struct bam_device *bdev, u32 pipe,
 		enum bam_reg reg)
 {
-	const struct reg_offset_data r = bdev->layout[reg];
+	const struct reg_offset_data r = bdev->dev_data->reg_info[reg];
 
 	return bdev->regs + r.base_offset +
 		r.pipe_mult * pipe +
@@ -1234,10 +1254,10 @@ static void bam_channel_init(struct bam_device *bdev, struct bam_chan *bchan,
 }
 
 static const struct of_device_id bam_of_match[] = {
-	{ .compatible = "qcom,bam-v1.3.0", .data = &bam_v1_3_reg_info },
-	{ .compatible = "qcom,bam-v1.4.0", .data = &bam_v1_4_reg_info },
-	{ .compatible = "qcom,bam-v1.7.0", .data = &bam_v1_7_reg_info },
-	{ .compatible = "qcom,bam-v2.0.0", .data = &bam_v2_0_reg_info },
+	{ .compatible = "qcom,bam-v1.3.0", .data = &bam_v1_3_data },
+	{ .compatible = "qcom,bam-v1.4.0", .data = &bam_v1_4_data },
+	{ .compatible = "qcom,bam-v1.7.0", .data = &bam_v1_7_data },
+	{ .compatible = "qcom,bam-v2.0.0", .data = &bam_v2_0_data },
 	{}
 };
 
@@ -1261,7 +1281,7 @@ static int bam_dma_probe(struct platform_device *pdev)
 		return -ENODEV;
 	}
 
-	bdev->layout = match->data;
+	bdev->dev_data = match->data;
 
 	bdev->regs = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(bdev->regs))

-- 
2.47.3


