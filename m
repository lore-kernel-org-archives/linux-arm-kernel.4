Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10456606A69C
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:09:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pUE3fM6n;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KPDfYahT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L6yYz5JC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Q8h4inwEdOV/iultZpSRkAgQ9Ab5QGfube1PhstdXHw=; b=pUE3fM6nMmZlDG
	YG35uXsHCj3Grfl1Rf3kCg7p/yRaQe3s1A8cHMB8+xRm7NUj7aQybGVEiY6dj/EEwT2maIbhBILfL
	BVWBgPJ4D7RVu8jgxssYURfb1a44hFI7MBNtAyGDvXtotBwOIcEekl9kW6CpoB+//PgFrVayuvVCA
	pqi/UV908MoeRylxwQ5VrZJm99p7iTeov8TKsbgyzPcCM0D3ECbldHR4WQ1Sxt/1DviUT30Rg087o
	0DnwXrWZLa6SSWNJ+1ZUlsDaJQ0xL9UWA1YTJ/9YuEX3hYcLGFt9gaemVXLt93TZiortGpt7cyU6R
	2PxIOIyFslIiDAsLtZng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJIN-0000000CONM-2XWO;
	Wed, 09 Dec 2026 15:09:27 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJI6-0000000CO5K-20Hu
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:09:11 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Ee20O1658702
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 15:09:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Q8h4inwEdOV/iultZpSRkAgQ9Ab5QGfube1PhstdXHw=; b=KPDfYahTWIwEu3lS
	ei+89KmF2OiBQw6TvxaOAu+S0kIy1t4WKZY/HktPvoEUrcFhj5RwYWuymRJk985J
	Z6ZzZCJeOwJga5Nv+XUPu/NMRcNMuiZcj9Qes0jJzMQI4qgU2K+1quWgdgWUVlU1
	/cd0rojhyzu00F5qP1sVa25U1ZrFVobzBUdXusKFfH+6EWVpjpL64UUA2S+Z2cWX
	Ivm28Ru23ZrGrE73SE+D2uioKUGwurc1Xtm0jXw+hhbOYiUaLUiBfW2wGccethhJ
	7GofKCQYu88j44Cwfzfn/Lnbn4c4aY+wZWfe6BB8euN2Rain4Pp5yxvyVC6ED8ws
	d7kyjw==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv84gb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 15:09:09 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67994567a44so1188907d50.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 07:09:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828949; x=1797433749; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q8h4inwEdOV/iultZpSRkAgQ9Ab5QGfube1PhstdXHw=;
        b=L6yYz5JCzxxMbfoKFLpQzBnWoD5jMXT+kiWvOHAvaZWlVMnu/7ws5hKqc12imJgkVy
         QhjxJNo9eMPxpnifTGDj0Q6mpBkcuEnPNzFusrdQEV/UzDyMfJyOYTdohLNFYzL/JgTA
         mTgMGZG2+mN4zGbeuIzyztNHGb8D2NWoT91K1BdLFufNUUNr4FcVO+IwIWpj0rD3Dacw
         nPICP8OHqR8ZlIYRkz1dopICdXqfNe+z2gvGnOv3CpcFRoVtlGJj61zxUHRaXN/N76r9
         +5+EZM6BUn5eviXxNXrAMvfLfhrWOrlD6/DzNQWe21yD7ZoLOPFBvB1y/kelQzdGibGc
         HrbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828949; x=1797433749;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q8h4inwEdOV/iultZpSRkAgQ9Ab5QGfube1PhstdXHw=;
        b=Yc2nECeuGbWeGsleETj0eR0S/uR/7HSQI6bhDS6+FeB7UZK1gLrAPfn57Tmn3mJShM
         3sxcvg7ygp5OdZVckMg4jwoxWFzaUfBtGRFmMIniiBjQZLSniJ3aYsjq4FNKSWJ8NQok
         iicu1HJKKvhPEKwoxqIcgscOymWdBJ3lZIwyrvrRtqxpBemJtc5N7CTLRIGtSUn6T+i7
         L9IrDx51U/rfEH1zpkfV9doc5kZDfOWIduuoxjd5Q+B6cX8oa4yjAskey93+JB8aIM9Y
         ZWVdPeB/YkBEa35Zh9lotV4v08PnIOF7U8bDA+VX6MEaRIU386EqklBj39kHMLzOZXgc
         /upg==
X-Forwarded-Encrypted: i=1; AL+hErEsdk5kJ171gj+xAE3GUnJqDySVFFy3p/3Xo96xpSA0JzdQS0wDjiN5fgyJ70yNqx7g9Vvzo0PwE7Bp9F3uRiI9@lists.infradead.org
X-Gm-Message-State: APuU4Z/0Lps0qFC4VH0KqmLZt1/UHllt5nPI4SMOFSFyRno5rORG8Z0R
	cU3/6jdy/j7DSiZc5zlD3906rLAyYkH37jSAiWfsJJz7b4x3Pkt9Dv7Prn8ueyEiwSQbdrDT0sA
	tnkExolPFPfdaEggk+CFPiGycLQJUpS3WsFv0OXdjju93+kdL6EK0UY2Vdezppzyjag7Yl8RjyO
	Oz2w==
X-Gm-Gg: AZFdTZcMsRx+Lyp+RMhVFslCmKO6Cr/RTd6c1JzD/fr9i6pf43y5pCfpjGsjCTUJeoi
	GMslqRvfoUzPCrvDFMN0awTn7JFfZO5GU7YVSx7WPX7lKXqixiaMNX3TKJ5iPleNxrdANe/V+QF
	jjahG1B8YlkRiGzLhCGl44PAMzwxuRsb9sVQNIqLqkd5kuVByMeK2qyHi8WEx12DwfGRrvOjVzI
	MZVRjMWs/RLu5tAR0G//Ll8J6e2G8/elUjMeT+9LdVlKS0XjFafgftS6KjriQdFDLlEz5Do8Ug+
	Cr4zs5FPfYraM1fRgxgzXnz/hzOuuVYK238vudo9VcPgqiU0uewDQNP8O7X+YxrVVzE8Dm51ATI
	jFhALygCUe0DSf1LxWCiTwLb5N4FNppMJfzV1P+o0Zgcz1GrdxbsYXzgTgIL+89DP0XpsPZUPxv
	cq603yzfxZ3CaTUCyGN6kR3ij+wTHu8xPdpcbvZJ1cbD9WVX4PpL4sbVvTnJFWOVU=
X-Received: by 2002:a53:d00a:0:b0:67d:d775:3307 with SMTP id 956f58d0204a3-6802db98d66mr960340d50.100.1796828948566;
        Wed, 09 Dec 2026 07:09:08 -0800 (PST)
X-Received: by 2002:a53:d00a:0:b0:67d:d775:3307 with SMTP id 956f58d0204a3-6802db98d66mr960319d50.100.1796828947823;
        Wed, 09 Dec 2026 07:09:07 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.09.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:09:06 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:08:39 +0100
Subject: [PATCH v25 07/11] crypto: qce - Simplify arguments of
 devm_qce_dma_request()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-qcom-qce-cmd-descr-v25-7-06fa78ed43f7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2677;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=aiKsk1GCZ5H375qlt1bC95jb6zC9DR1gvMgt0Qiz9Hg=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW79jwqBCZXOoxPFeogOH0nvJY/bBJMC0y3oK
 Gw8Wt4w6qyJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/QAKCRAFnS7L/zaE
 w+j0EAC1apQ4tKeTNmoMxwidJg5UOREsOFlZzHXXu/iBxObmMoU2euP4JbkCtfzsg9WL6wF7MVf
 TpxOiNyOToY5YFiOESbygj4AOiztfXb2aVL6w08ceqq+F5frEtLP3gZDVIvCeAzSmS1At2u0gBo
 yz1V8RX1XfeBEKn5TMY+1BN5nDOoLmPyZMH0YC7PRJidZXvQVm8bWyRavD5yfE0wRfOflUCNHh9
 xBy0sdpMDrNQPpcwi4nTDTbT39gw2dS1iQIBM/+yLhd/Nv3VYKSFEN6U+8BfxumthddnbtvfaCs
 RbEl54c59RWGM+aOethrmTpH7oPOQYerGp4GBNHdzz9FhEApeXZgP1izke4t8/ZnblZ7tu90b7x
 HPNdqulgskTaqngEiU+88YF2ZVFMagA8XoI+onpmS0iowYRnfWJo7xb9x3QW44MhWqTKxDgBMNO
 P0GSgHUm2LD1fP/+/cNhDL/UmQp7TsN9k53AsQzgPj1e7+APjLVCXBEtb2j+BdtrNZlngAqZPJm
 Twpu7woOd147WTA8R4UbqxzL/mzts1wQTUK9VN6XjBNdg3eg7oR1/Tki6AY3xhff0E8GFUxr5Yu
 X3c4PEqv/m4XPZHtBErMD4RX5Q51zeL7tDUuzQvAWY7HNv6gUUPVvDc/fM2T4oG6W4Rt+JWADhR
 Y+RD9vvqBuW7udA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX3CFR/quEG19a
 0mmuilko3uJJT6UIxwuvKVtj6dt5tdYPh+5tPwMkSRp0huqwQmMLYkusBbswV2VMrqUJ4eQJw4g
 GHKLYHj9NhWRM78GO/ACyRseUygo9ck=
X-Proofpoint-ORIG-GUID: vg1-n_EAvGfJujOnwluo1CVU5POkUD-m
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b196f15 cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=KKAkSRfTAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ZdBjTw1RFW7DKV3ZWpYA:9 a=QEXdDO2ut3YA:10
 a=uujmmnXaIg8lM0-o0HFK:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: vg1-n_EAvGfJujOnwluo1CVU5POkUD-m
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX5F8IXEZUa7nX
 po5PxAOBp9n5/G90lqYTXt0706Bjvi2rgKTzRhIt0DOHejVBe4ToPTywGx8d/hVl5d8a/H+1MKy
 OBjdjMyZJxuZWWD9jURQoKkXRRRPam7JzoAiPfbT+IQVMq+IiulHbS2P7O7mSTwgqCzSazFltKE
 biX2H8jqcWOnel3t/8wTMbob6Hd2PC+NMwqkfysOc2eQvagYpZplL54Mr4JqXvTcce4yvpUbp6v
 ody+RFyMCrx3IyWmXmU6+wbs3K77HvcfWrFk98JXFMb4Rrb7pBKVPLbxcXKfLx69GgXudKwjS57
 KP1SEtvVep+Q8d6x5DyYc26tSJnkkwvKScZ1gZGokV1ngoMvEoFm3YscqrFcRBZNvUqULRsfRXg
 arWd2kYBiZVbNS5RXp32Rju46g+mlTOVEUgTgoni07LgxqjZVqUe2GrtzAu7h7LhRgaz8rbp4kX
 E4sgh34qKQ+Dyp+Pezw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_070910_660304_DAA552DA 
X-CRM114-Status: GOOD (  18.69  )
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

This function can extract all the information it needs from struct
qce_device alone so simplify its arguments. This is done in preparation
for adding support for register I/O over DMA which will require
accessing even more fields from struct qce_device.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/crypto/qce/core.c | 2 +-
 drivers/crypto/qce/dma.c  | 5 ++++-
 drivers/crypto/qce/dma.h  | 4 +++-
 3 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
index 2f6ebcc722772ffbcb4e384097800dd63668c51c..29bcf770146cc655c1f608e6cd936cd6e4c0d0dd 100644
--- a/drivers/crypto/qce/core.c
+++ b/drivers/crypto/qce/core.c
@@ -290,7 +290,7 @@ static int qce_crypto_probe(struct auxiliary_device *auxdev,
 	if (ret)
 		return ret;
 
-	ret = devm_qce_dma_request(qce->dev, &qce->dma);
+	ret = devm_qce_dma_request(qce);
 	if (ret)
 		return ret;
 
diff --git a/drivers/crypto/qce/dma.c b/drivers/crypto/qce/dma.c
index 8869b77484d8ba938f2b55be19cef4d1b70ef2c6..99ce93eac4d6e0327ec0eaa29cec206a3eb33c1d 100644
--- a/drivers/crypto/qce/dma.c
+++ b/drivers/crypto/qce/dma.c
@@ -7,6 +7,7 @@
 #include <linux/dmaengine.h>
 #include <crypto/scatterwalk.h>
 
+#include "core.h"
 #include "dma.h"
 
 #define QCE_IGNORE_BUF_SZ		(2 * QCE_BAM_BURST_SIZE)
@@ -20,8 +21,10 @@ static void qce_dma_release(void *data)
 	kfree(dma->result_buf);
 }
 
-int devm_qce_dma_request(struct device *dev, struct qce_dma_data *dma)
+int devm_qce_dma_request(struct qce_device *qce)
 {
+	struct qce_dma_data *dma = &qce->dma;
+	struct device *dev = qce->dev;
 	int ret;
 
 	dma->txchan = dma_request_chan(dev, "tx");
diff --git a/drivers/crypto/qce/dma.h b/drivers/crypto/qce/dma.h
index fc337c435cd14917bdfb99febcf9119275afdeba..483789d9fa98e79d1283de8297bf2fc2a773f3a7 100644
--- a/drivers/crypto/qce/dma.h
+++ b/drivers/crypto/qce/dma.h
@@ -8,6 +8,8 @@
 
 #include <linux/dmaengine.h>
 
+struct qce_device;
+
 /* maximum data transfer block size between BAM and CE */
 #define QCE_BAM_BURST_SIZE		64
 
@@ -32,7 +34,7 @@ struct qce_dma_data {
 	struct qce_result_dump *result_buf;
 };
 
-int devm_qce_dma_request(struct device *dev, struct qce_dma_data *dma);
+int devm_qce_dma_request(struct qce_device *qce);
 int qce_dma_prep_sgs(struct qce_dma_data *dma, struct scatterlist *sg_in,
 		     int in_ents, struct scatterlist *sg_out, int out_ents,
 		     dma_async_tx_callback cb, void *cb_param);

-- 
2.47.3


