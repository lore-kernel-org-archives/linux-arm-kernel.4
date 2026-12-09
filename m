Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE020606A690
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:09:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1DbP7ws0;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vdy4cBt2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i7gWubtK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dlUkAFah1pDGr5QHrYV/fCibSgsHOCGU+1f6tDZ5iKU=; b=1DbP7ws0rywBNY
	VIoNpOnNG7MJHyCxHs4+HT4jKvbazVM20niGlTCY+9kyWcPp6mxTsdJ/N7ozjjQn2Dr1kuDma4kOj
	2BXp+ul02JzZGvh17zEEQw6y2LFGHNm0gq14YzIYFhSKMbL2nHaSN2t7imlccs/dSAX1SZQoserDd
	ibELHl0mmNex9E+KoG2S7io97X/IoRJTtZBIXCKl0dHXfiQbF+bK9FdeWlM5DKx85HAjTE4Afo3lb
	0FB0dwsqHQtQayJpZO8SHuEqsFvNtzSITSrEj6axs8bldizlVIIRm17brZC4l2MjI4WcUDPW9yDpq
	rMhjv47eZYIoBUke2sNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJI8-0000000CO7P-1KeC;
	Wed, 09 Dec 2026 15:09:12 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJI4-0000000CO4D-1I68
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:09:09 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASnV92234460
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 15:09:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dlUkAFah1pDGr5QHrYV/fCibSgsHOCGU+1f6tDZ5iKU=; b=Vdy4cBt26U2i8MPH
	oWeEZ1WAmoRTzq/lxJ9f8LdNgEwMN3tFPU7WXc8VEk5fynDF+ys6VBK3eL8RxdeO
	h8WNEs74DubHwZqWsvuuQAIR/Z3hIRWttIL/BSlxobXKxd4pEd3x3ijcbA5R4yZW
	H7ktJDuWsyKC91ISZ1vUBbXkSTxAERqifwUKEP/mKWjXzBUC/RUBCthIRt75PfI9
	ciUsV5P+Zwtw5/NRxulRkOYV3v0DNwtGQA1mEcdtGUvwz2Z+f/+UD7jx0ArikZJ4
	xoXYMEGvQQ4aBk4bv2VXnbStmr3GLzcKjIB+1HcEr87gYwRLTtGpe0+M6Ky/teHX
	Yr+Ktw==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcjxtu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 15:09:07 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b3ad09ad82so17195327b3.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 07:09:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828947; x=1797433747; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dlUkAFah1pDGr5QHrYV/fCibSgsHOCGU+1f6tDZ5iKU=;
        b=i7gWubtK5zDH1uz5Fujr/BTIRJDm3CI31bkrqMljcFU7a9nJphZiWNlBJAUnabgLbk
         yJ+DuZjRvglmpIUzdrFxLs7iXwQ4HVksQvG6ybjutLALk0rk9kxg7nIw8avhOUhcJQb7
         bp3pKiA1NKvxeB2VHeHR5D/l/A231Q5MdWq9UflXRIac3t+SFoAEFDAJ10onI7MiZ6LW
         YSOigdiLIvzpWUTc7aJDzD3MM6YboxoapxOkaKTVDBiREMgkPsejAarKwNn2/QK2VwtF
         kycz94aLrnSfonOoHFbLFk1zpa0zaPCdGJqpYKkwTpwqIE5aDXJHXYP+ISict4YyvDUL
         nIYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828947; x=1797433747;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dlUkAFah1pDGr5QHrYV/fCibSgsHOCGU+1f6tDZ5iKU=;
        b=FLUKjYl/PbyAPUO67MygRaEXKaaBaGS3o67gnWLtmpQZZ8h4RAm/BBEkPGTZ1zPRRO
         PCMHIjbze1MBVYZ9TsbKFLdPF+1P9Lz792ESq9tWV5qcoQI5TGwFDXRym/hMk7bU4DEW
         cuhZqWQ8o/c7OihaKfbXTJin6dW+41VuHxmgZA8h1nUPTiRPfE3hkSe7DrN6Q3cIFj3M
         Qc+xmkDhbmDkqz2ml9mVakFpUx9FNqQdwvpr3d4yV+4Y6AKIVuvYS5KxhQWbHURRGsJu
         WiZ4i3QhbxV4/I3NRIisY/2EVCAooXx1eJWMQtCpMEd4hfxVefWc1ifR5hIx3Qvuzk+D
         mgLA==
X-Forwarded-Encrypted: i=1; AL+hErFR2YXcmw5RbvmLR3CvVskRsYG8SEBgFGndVKCmWOp/P5t+UD5pQXw1TNHz2dhMrUj7649hEr1xqC7AWrS/2Yb0@lists.infradead.org
X-Gm-Message-State: APuU4Z9lN1f90lJ890YaDAdZd9HuBtVASWh6i82GUAbRBzKT6T/9sLM6
	vPPuKviS9p/PafEeYsthoi5ebrCgQVH1ed/RfStrOtdKN2xiYyVekfYVC0MiYMou3aEBwSPAByq
	0fTsrBxeZiBYX9UDV3ew4aai4LyocOw/dz9pySg7CAX+R6Bsh7OBcxRxMe5um87Rb6OVxY7RgFf
	a0lA==
X-Gm-Gg: AZFdTZev0P9FWV0uXbZALstc8keHHVaWnUSwfGKbmP6xzTcI7KaKLsRMNAFotKswrF1
	UI69xA8+ey3r0qTcl1kgso4FV1rZa2uCWsnAlVq8dGZFbuJaZl7dRhv+kO/2qjP+ABQXmGiAVu8
	pVx9NLnUu5ECqcPm+t7iiz+VypvZHir4RUCyDvcB3wdh64WTW+YXFkDqb4dcrIQzzCD5NosayuT
	JshEdpR8BgMkZjMSJaCtNMoFTEUSey7vOAtD0TpWE8mB5R3Hs/Po6WUydSujFiXW5tqLeerk+W2
	2TeHwTKb7a4/1/iftaCn1zwvx7WjhJS/T+JdNK/CsHs2EpY6gz/7Dbk26x9s79pknHTvUUDjhhx
	QRIS0ZOCUQpdZR7YQ3GgM2l3LzQJYHA0ZRZoZMmJ4i2JK7pXkl1O/aaqmIuYzSZOMyZii0gL+It
	erORK7Kj47UvagSufHVAiopqQ1+Tw6nSq0PlqtFiKIrc0WeeFYiJ7PBOnPm4lLqgU=
X-Received: by 2002:a05:690c:dd3:b0:8b5:4cff:d81f with SMTP id 00721157ae682-8b735b41259mr15108797b3.42.1796828946359;
        Wed, 09 Dec 2026 07:09:06 -0800 (PST)
X-Received: by 2002:a05:690c:dd3:b0:8b5:4cff:d81f with SMTP id 00721157ae682-8b735b41259mr15108437b3.42.1796828945728;
        Wed, 09 Dec 2026 07:09:05 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.09.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:09:04 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:08:38 +0100
Subject: [PATCH v25 06/11] crypto: qce - Remove unused ignore_buf
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-qcom-qce-cmd-descr-v25-6-06fa78ed43f7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2066;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=x3OlcFPgbKiik1SKfV1TfJwGI0sLY7GugTzS3IHjgKs=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW7800vpHBPknNJOdAOx4/Dv7ADP6IAR1CLnC
 i+UgtAXOOaJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/AAKCRAFnS7L/zaE
 w019D/0WfNF+vphuHhWxt4zDqqbZV83zvsi9vz3bZQ9M5bP9VunMDSpHRd3VmGoAjwdml3KEeeU
 Zp8B0wZgTBoB+daALNbDJ2spYIi3X8OWfWyfUGzi/vR3ZLrv4PayzPjLq6oNbWWWhZMHS1oOL/d
 hW26D3EmVETW1nvgordK4TTvMLKB7myLXDsyJGWt1iwG7CTToi/F0X+P72REL5LRiYTc5cbA9T4
 /zjJGj46loCETBEjzA60h505bQZtceM2ttsvtC4ZhmwDcCTKq2mx0NhxaP5+WXlBU+tDssurG3E
 QreSsMGXdHDhiOJpMzH5SWdDxsS0lUyiZHH48A9rhUSblzWqIvJjjF2SwFZSdt9+NeDCT8utt0v
 sy96XddSOtBtQBUaSaGW3a8VIVT/qHo73J9LeH57kU+cwgzg3kddMn3fU90Kemu3WT2Apj4FQzF
 4teqmIncg1zOQW/KZLCeVBmTnsryNt5H3IdX6mvGnZXlrDCwgyrAzbdRLrwbRG+8v+vn/xWwQr6
 84bHUetm4Stz6vfS5nAI5jZV/c5C8pshQLCYvwAK+8X5F72zxmFCAr2VS+edmLieLi7mKzp30Qz
 vTnaKMkBIx5TclU6oR/XX+y9t2XrvUsZTnPtii0Q58fKTo4Zd/oG4mskHNQx3F/oMGiRkJg7t13
 eEk3KXhMSDs1eAg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: X3vRAJjMGbWrzpXP_2JgP79WDIMF7ZRI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX5CFHUQT3xht6
 e9eeAmY2V8Re0WneakTfBVvynO0CkJSt0aVqV+FCNvuWZgS+McnEOkUlSir5QHZutTm8q4DsiHw
 ol+TV+oudEOjVI3WT8lU4/7mA+4kCA8=
X-Proofpoint-GUID: X3vRAJjMGbWrzpXP_2JgP79WDIMF7ZRI
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b196f13 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=KKAkSRfTAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=tWRRbWwrKX-5tUpmLDIA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX9apT+b7CGBDE
 vKbC7e3CBFUK3+Oygu7XGsZEjNVv2a2oj2suu+tDJIYkKuET0oZeG4zlnDZKGfCbSQ68SAGGozG
 jwrzbvWVAl2n1CDIb8IaWEmO0/z0zxD87gpmw12YWMverw1GcS+VknLJ8J0x73tZbpi0HBI3OBg
 0l8VlF6IAQq663pbS9jWOeWUq8bvDTyHzp+uXQ0mNyl+goD8Ct9/OvdBM0CtCO26sdciJ1Sw+RL
 X1ef20gE8Q1yZSiWM13cQhCyaegygW8a2M0z9xcQ0cW2ET9WGw9Yqqs+HR9MMMuyVZQkgE9Dx0r
 XDBjrCs1Wkw85YvKfIvLJqqCpiw9dQWua+U3OH9ZOIuOz+Gjjs0422IA5j9tzPyLMStRaCncryo
 7jEICSJXSYSGVb+9D1q22WGQjPCzgxdO3AqLesbm1Gf+sJo82TYaNod9btyDeIt3+BajxX2VBaM
 Msby92MZneOVTDJotpg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_070908_469845_B12A868A 
X-CRM114-Status: GOOD (  17.68  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

It's unclear what the purpose of this field is. It has been here since
the initial commit but without any explanation. The driver works fine
without it. We still keep allocating more space in the result buffer, we
just don't need to store its address. While at it: move the
QCE_IGNORE_BUF_SZ definition into dma.c as it's not used outside of this
compilation unit.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/crypto/qce/dma.c | 4 ++--
 drivers/crypto/qce/dma.h | 2 --
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/crypto/qce/dma.c b/drivers/crypto/qce/dma.c
index 0df06e2903f06f8b966fa58befb26efd5bc50a68..8869b77484d8ba938f2b55be19cef4d1b70ef2c6 100644
--- a/drivers/crypto/qce/dma.c
+++ b/drivers/crypto/qce/dma.c
@@ -9,6 +9,8 @@
 
 #include "dma.h"
 
+#define QCE_IGNORE_BUF_SZ		(2 * QCE_BAM_BURST_SIZE)
+
 static void qce_dma_release(void *data)
 {
 	struct qce_dma_data *dma = data;
@@ -41,8 +43,6 @@ int devm_qce_dma_request(struct device *dev, struct qce_dma_data *dma)
 		goto error_nomem;
 	}
 
-	dma->ignore_buf = dma->result_buf + QCE_RESULT_BUF_SZ;
-
 	return devm_add_action_or_reset(dev, qce_dma_release, dma);
 
 error_nomem:
diff --git a/drivers/crypto/qce/dma.h b/drivers/crypto/qce/dma.h
index 31629185000e12242fa07c2cc08b95fcbd5d4b8c..fc337c435cd14917bdfb99febcf9119275afdeba 100644
--- a/drivers/crypto/qce/dma.h
+++ b/drivers/crypto/qce/dma.h
@@ -23,7 +23,6 @@ struct qce_result_dump {
 	u32 status2;
 };
 
-#define QCE_IGNORE_BUF_SZ	(2 * QCE_BAM_BURST_SIZE)
 #define QCE_RESULT_BUF_SZ	\
 		ALIGN(sizeof(struct qce_result_dump), QCE_BAM_BURST_SIZE)
 
@@ -31,7 +30,6 @@ struct qce_dma_data {
 	struct dma_chan *txchan;
 	struct dma_chan *rxchan;
 	struct qce_result_dump *result_buf;
-	void *ignore_buf;
 };
 
 int devm_qce_dma_request(struct device *dev, struct qce_dma_data *dma);

-- 
2.47.3


