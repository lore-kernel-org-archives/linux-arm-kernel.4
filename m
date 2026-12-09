Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F36E560A2631
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U+DUbCeG;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d+G93CIv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gHeqKSmM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xGvay4fotr20atZcNss5HWvI+cxZV83+7mUNiQaEmpA=; b=U+DUbCeGyxwlyD
	I6YAO0sbSm+Y+ghOQ/8iyv/UZiN6X377+qyNmPzlPHVdtoJGWEYr9V8ZU2N23h8wG7zpPheXAttgJ
	pc1oa1GrJxuBm3J8UW2pMB7wwze8PrETZxc74k+KDZz76ujJYKNLAfSbD5ZsnH5mG8/yGz6TSh7Ky
	s2Xb5DnUqe67+8Dl1m5S1QlArVN6CJx06SP0E2ZOObrT6Cl00Nv1PffVbhorBMusREStUa3/edMuI
	ZpO5JE7T+u3BOvblvTDrMYhLkYLA9z1PEH8foptKvDCrG9F01tPkcLtrfwYyXCoUebqvWtuiuecPB
	03WmhNrAx8xnhYkNDAsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJI8-0000000CO73-0pR2;
	Wed, 09 Dec 2026 15:09:12 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJI1-0000000CO1t-4BVP
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:09:07 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASkfH2234391
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 15:09:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xGvay4fotr20atZcNss5HWvI+cxZV83+7mUNiQaEmpA=; b=d+G93CIvHSg2nKcF
	F4lKeNn4UzdGR3083d1zOHiU3deXis1AxfEvQMSMJVG7KXbFTKaFL+xfg/0qRdyB
	uhwPc73PqlWAHwC5OWcbmYH5gquTDlnCJmYTIBeASk18ItyKHw/Hj1bMF6wHA0ag
	jueWI0mG3FV8lnqzEgthvZRnCBhxChqb1aZdXIQbfme6WgK8onSLN13vbNkP2TpZ
	QI5t1nFO0iwLzS8LTPFvgyy7zk7dtQ6q15GAuNkYzmY7D8J0Bg9GaxoWYVlui2jZ
	p4MvB1A8KSyvMnpM7KHiFjWVen9ARAGEcVKgtMSdYIgr3HwCl4opzDGKr83Bd5tf
	42mtkQ==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcjxtm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 15:09:04 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b501e92b97so11217107b3.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 07:09:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828944; x=1797433744; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xGvay4fotr20atZcNss5HWvI+cxZV83+7mUNiQaEmpA=;
        b=gHeqKSmMAbPd2u65HJKdfD90pAiO3QEyN6b+NpPEo0vyPBUJfswMhX/AFAZjo09N0+
         U+iJwDT+y7pa1rYU9IaAYge9fBKhsr6Q+tm2QweCdEJLfyKtjJ3Dh5fWz+QfxGrgqK1f
         1PEOQcAHA8lfw0o9CYTsxJY7Xwmm/GFmUSLUxB6wQbfbEB3SJwZyl6IxhmXBMWITboG2
         NEFuGmGlPsba26qO9IStr2FOeoBP+UHLFpzBX1AFSCM9oafN0RitmgtkJmI0l7EgoZx0
         YSgfkUZswWtAi+U145bMNRyc+Mo0eNOWot6+b5/ou1gBQi1gEUohMfufL0oagRzJpAp5
         cfdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828944; x=1797433744;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xGvay4fotr20atZcNss5HWvI+cxZV83+7mUNiQaEmpA=;
        b=J1atAXPOGO/7h1vmcA3TT85BoE9qw4rL6xs23p0v+3QvIcfTTukkGpI8l3/wKf9Xd9
         3XLtLvpWOXESTl6I6Ok/t3C3yJf2vFSYOik4hr2ppkneVoGeCKLXOpVXuCdxJUwLsh26
         ldyxytU6pqwU3MFOYPoYLe076u5l3wfeF6N+RbygZCE+FGRFb8xrqt8tIzoUkJS9yQIC
         u+plTWRcmLdaW1WdPLZfm4Xvx7ySKghqn86sP28O8+BlVNiqv846qEQ5zPWm60CNbSBU
         WPsPnpI/lUiNBx6Zgz6TCkkaXoQNTv01Z7E2u1ElOV5fuieOSgBBYt3pXnZo2TlTBHnO
         fkpw==
X-Forwarded-Encrypted: i=1; AL+hErGpSs4lfIj8SbF4S+6vTka2VfdS78BvqYQkmHQsmTjf+KVpcV6DnMwcTYM+BHq5YhHRWKr98FJK2Y7qVzZBHXf/@lists.infradead.org
X-Gm-Message-State: APuU4Z+0hRkbJpXYLFa7YcLm1aF9oghfbdxzfNFclhmGNnNtac55Wwkb
	aWyg6vAgjprsZuuod3ERc4w/iTslFxOM9IS0YGlP3Dq1OBehOJBC62zTXoEqfwK2I1QwYr1UdVJ
	XrMYEghhLnJE/17lwcTkWrLw0T4rYN4Z2kOMivBzLnM33SI8Gw00wy/5de/B5/GDgX99i1VmpgT
	wySA==
X-Gm-Gg: AZFdTZdtOOkjXwWq4cORKtoq4WshQHFN4MRB7e9/BFG3H9oVFfFnR0rY6zqdRIVygS6
	wVFakX7xEWsB+Gpr/qlEtVqAz1G/5UnmmSxWUmoHzN2H55YMsOsOH3iFYxLV95Ubze8i49yFQIx
	6NrkMWcsjCrBhPTYXG0w/PvHFGhVjQmAumfD3iOAI3CfZorqfJ/ErNGlbDTe1Lsx/kNa6U32zws
	Pk8ZfxnIKs4zxRevB4GRoj43NQEWnNCGlS8B+fbCdljCqdhUR0zX8QzcHGXwxFNE4IuE60no+nF
	TseoU8MCZhRg7jnZP3pioiUwhVhc0U2uevnCf0BV49N95D0yBuruykgnTMZ30bM8kwbo+Qwk5R3
	UsNckkR6jlFjSw5UpSOJ2yk7GHSikp2yQm+Gq2FYgznisDkkPLY5ZpoqJ+B7WTqe5yXp7jXJSVs
	npaxg2KfA1jfkGojd8zIemCTrzMBtUrG5xHU5LiBchqrmm5NoTXP1iMOuNEgB5zPw=
X-Received: by 2002:a05:690c:602:b0:8ae:8021:568b with SMTP id 00721157ae682-8b735adeefbmr11622427b3.55.1796828944055;
        Wed, 09 Dec 2026 07:09:04 -0800 (PST)
X-Received: by 2002:a05:690c:602:b0:8ae:8021:568b with SMTP id 00721157ae682-8b735adeefbmr11622207b3.55.1796828943462;
        Wed, 09 Dec 2026 07:09:03 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.09.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:09:02 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:08:37 +0100
Subject: [PATCH v25 05/11] crypto: qce - Include algapi.h in the core.h
 header
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-qcom-qce-cmd-descr-v25-5-06fa78ed43f7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1296;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=jBUyjsGBsFGNSfBSROOJ6JRgfSyXbOjxhaZbU03VvTg=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW783vU+RraOaxkhWxylRsEogDZERPIRP+AW2
 7XDooFCNe2JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/AAKCRAFnS7L/zaE
 w3GZD/9qhDgVfY55s/8wiCeMeMh+hLyRoX5W9pAIrG9lcoARQNtxqRq28NUTVE+2S/omhp/mkYM
 MAbIlD3y5n22hi/mYbrzL/jAxVlOjZjDSyrFE9vhNfuKRDBtq0ZcHrroUY3bf83hqJI29sSSeTv
 lazcSX9ykhkcFSXmOcZiAozBxFTC17G2ypcDbt9HbbWTBz04U3eYtlBIffN/U2WgXDbBHZdabw+
 5FCyX3OSGw5TiLh/DGQdtJEXuAfMYGkwrol2rcU3xORsTILfkLV2DRdqFA5fNU/PSId33eOMF/v
 WeIhGbA/Y2VPJbC4K4Pe2uolGij67/tfauCWW1cRtK3O1QP5PWzS23/tkgW+4NbyLrRT3PwHiIK
 KVhtNH5MzmUM1oO14Ra5hySKwz6Y+2Q3y32dTkXg57c5b74U8rSR0icEMpE+Cn8Cq9+fNXvy8HC
 Fbq1hjWCPV0KIVOiJOKlSX1GZULRndHxKiRj27BTAvXOlSGYjtKXWdT2jp5UQLIIwAWvL5OAmTW
 dquABXh9ylSU8orn4MQQLhgItUvR7XQDiB/lTdVqAMMXrkRN1UoZD61510O+jHL6ZIbMaelnUs3
 qNgTuypF8uRhZxYZ1+jsKIatgMrJOKa1cXdd+9jqLmMqu1MmLHhsIlAkFQo7hgLditD9Hy7cDeU
 E5IDf68383zQIHA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: uIVygxb8tUUne8tjp3CoeeO0V4cQ7GTT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX13/LSgo/VGfl
 XXJiw0lnAcxJ98u2uu6fg1sD8dObE8BB7nDPNjrNbZIvWr3l4fGLFr+xb6hekm8adfiXTSuupMr
 Ci+lVKnkjZuVLBa/kYRBSee3i3M0Bhs=
X-Proofpoint-GUID: uIVygxb8tUUne8tjp3CoeeO0V4cQ7GTT
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b196f10 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=KKAkSRfTAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=VbU8e8XfQsasJhVEFiIA:9 a=QEXdDO2ut3YA:10
 a=kA6IBgd4cpdPkAWqgNAz:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX0kunf2aycnIx
 oHTOSlyjJkAKcMHXeHTswsjThlHcczW99GHOws1R2LT64xmPjgwGvF19sruYY/A5IpSmQP8pTrw
 85u+jhMlAcbpbRUy/Rnr0AQPl6fBNijEIRG8awK19H5OelFD7N8XOwWgGl7UfDQ2/lyexwf3pro
 qI2qNWLy42lPM0Txd2/1ZsY9SFk675iob83ukVHk16FIL8ddVNbh57zbG9WFoSRwCqGBIoqO4kp
 RMv897ZkIfeNvEsXs1JiM24sNZ87WD38Jt2R3U5Akwa7p30txzaq53TcAboanWNrRWZpsCl2FUV
 VPVbSVXCB3dAhP+LpLTHAWWyD2IdYGndJ0ZVqjg7OudwLT/jxKwUZRDBXVe1l99VVvH4vy3PwjX
 i+G/AcNO+EqPHy0iXCdNc1J+ifKZvLYRpPxysSL3JVVR2W7SgJlEPSTGodQwjzvKVkYMD6usIos
 yyjUWA7Bq6SUsTURVQQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_070906_188822_8365CB51 
X-CRM114-Status: GOOD (  14.01  )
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

The header defines a struct embedding struct crypto_queue whose size
needs to be known and which is defined in crypto/algapi.h. Move the
inclusion from core.c to core.h.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/crypto/qce/core.c | 1 -
 drivers/crypto/qce/core.h | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
index be697ff466b7d366c9f6ae83220463a2bc43994e..2f6ebcc722772ffbcb4e384097800dd63668c51c 100644
--- a/drivers/crypto/qce/core.c
+++ b/drivers/crypto/qce/core.c
@@ -16,7 +16,6 @@
 #include <linux/pm.h>
 #include <linux/pm_runtime.h>
 #include <linux/types.h>
-#include <crypto/algapi.h>
 #include <crypto/internal/hash.h>
 
 #include "core.h"
diff --git a/drivers/crypto/qce/core.h b/drivers/crypto/qce/core.h
index 6eda6e617b811420c0c3cc53988cb15a23abafe2..53a6aa0fa71b337f28301c0093c1847e30ddd803 100644
--- a/drivers/crypto/qce/core.h
+++ b/drivers/crypto/qce/core.h
@@ -8,6 +8,7 @@
 
 #include <linux/mutex.h>
 #include <linux/workqueue.h>
+#include <crypto/algapi.h>
 
 #include "dma.h"
 

-- 
2.47.3


