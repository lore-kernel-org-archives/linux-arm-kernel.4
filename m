Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB719606A688
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:09:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oJQ1YeDH;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PuQcAy2e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jk9/3LRG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MS61Fl3xuyd+Yo5kKy/U5SL3N7603l6w+vaCHLJTqIw=; b=oJQ1YeDHPitaNu
	t8OQxidkFWRZj8S/GsBGSzipM/M6EcRjaap7Uw6ObkG2ZnBR8YEQT59LWk3QtdDOuhoAYUuzQsvvQ
	oq+Da5VljaaWno/fMNwgc1FHt+RxyQqttEP08rHF/TA8KbmpX1Scgi+CjvOPYVh9dD8NpO13huR3q
	bhnIt6hIw62pzfbMlQNEHKpWJbPg3AOOvqUEaRLN2QDexH0+43K6JKYL7LLjPhxec9NwyIZp1DlPr
	YpFn+gBKm8zgogrZ+EEj36kGmi5/50C/2toqc0FzyHLNt5ZA1Q9NK+DRoW6zTWLMfrFgGSqB81MhJ
	GjeEHOKwO/WSv4nJiB+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJIO-0000000COOD-33ns;
	Wed, 09 Dec 2026 15:09:28 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJI9-0000000CO7i-0nl5
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:09:16 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASkZs3088412
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 15:09:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MS61Fl3xuyd+Yo5kKy/U5SL3N7603l6w+vaCHLJTqIw=; b=PuQcAy2e7eqQ7yro
	kFIYg2+uMmgs9moAHy85HGSW034pwUbbxR0KxHQmcAa3x4T7TyL7BEEmiOUycEg/
	5pxp9GOkoM3jnkCkfJjQQecX5MqlFPtezlfBWE5f4LUpOR0HXH6GfL7YlUKDJZoN
	LWtyqbVSAADIuYA3c6lwyyTO9/ddr/4lKauKhflJ0xOpbfJyfLEX7TbKcPKemR6b
	vA0AIz6fTP+fX+n4aj3lQsr+N172xMYRTKlJdNNG8hR6pcWxuAAMEiQl5nxpnqe0
	blFfTLKD1T7k+WDB7t7M4W2x6Qzqoqg2E64EsfuY+laK7NcGzCWsdrkQOYvp7FY7
	FR9RRQ==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173t6n4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 15:09:11 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b0bf2140b7so18502587b3.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 07:09:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828951; x=1797433751; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MS61Fl3xuyd+Yo5kKy/U5SL3N7603l6w+vaCHLJTqIw=;
        b=Jk9/3LRGapYpi1Hnf1rRlB3oXqE54TB8KaHL0huA2klY8SEDcMBDWj9m3VMIpR9RTF
         kinEUC2cGihDidCjLA9emkOf/jZ2cy9Fa1sSEsVwd8kpZlGIQWY013yCNu+DkTfvLAZ9
         LvqHxPWyNUyh+zaXmZ3NJ4lw7JNn9pUl7/poaOo/AGjph3yziQoLMTontPY2gKyDnKVv
         AXoC2v+LhR/5Swf6pBVbu+M+r3VHZU/gAWV+BWJSr6YD/GXbhDL1wt4PdX+mKgOc8pv2
         Uf1C1Wd76pOtBu8y3h07LPOY2Xoh0LkwUMN3JkNDG6rUXdFvu6YjZ9Y7TbjttlpUv7mO
         V9JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828951; x=1797433751;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MS61Fl3xuyd+Yo5kKy/U5SL3N7603l6w+vaCHLJTqIw=;
        b=ZmXlHJWgCXZpdzrai91eu6wD5NE1vZ95oRaGeSkTmdmBXsH4PCbc7j6eTUwkvNNYaO
         gFBpcJ1ElHWXP8ymElYd4kUMrr2B+nuL98mU2M1j/DgOpKIW8kXUqf26hfudmQX1jWn1
         MwH0JQNa3b4ycLpRD5koKYqZpM+TC8FzdH/WGuY5bl8blkxcJ1FTcvsfSG1C3wYNQmxz
         muuX3Hnvcx4d4IZjowGviu7+2DaZAhcwnYheBaqsTcWOH3P4DvqYQOrthDyIYOYQPl8n
         epkwN34E+CJqkHtXBsItDufcvcLGa1TYdRRYfczN/OM0X+xZDlqITYlkJtlQsGXVo2hh
         qxnQ==
X-Forwarded-Encrypted: i=1; AL+hErE8sFBbZpovZdC+kAs7NetkIJeSZYqvSgaUENXXwgY6H67Dxi8GJJgR5QXmQA8Hi/ycTwmRh+MxP43If3JNAWHk@lists.infradead.org
X-Gm-Message-State: APuU4Z/ATzt7WkqqUYC16Wem0Ob+NmkDuXlQaQGZ5vF6b5KZRyR+D/Mu
	rr8Lb8WHRHAp0kf+Nj0lJVkpe3Tk/rgK3r2lJJQGXnib8GKmdlqMs/OJgP6HJwzSjwdB35ikq05
	e0hyf7Ov6yIjr3c9wwUhrykNtxzjRHAvY9IT8cpHD89j70lnwyTn7VwjuXIh13ri+iHgnDTLYec
	Pq3g==
X-Gm-Gg: AZFdTZcv/xmB7C1XfwhAebnxh/K5jmfbSTdEx7tbXDwgtajZmE7cLlYFNP2qXZ+btF3
	MGm5kO0+QO84bGr3PkAfLEcTLoCp7RoSRGKCHq0eHcdvl/tGMXKLojqaqv4muECiFIrBIby7vcI
	smvF6e8EpV0iayCmZ3ePCgEAhGJlRLQBKHby9H2ukbw0grHTk5YaMfe0NmgP1mJWOiOTMzGJwV6
	ZNeIr328Ajw53enipijrB3n9/msX/biz6OTtACF3RihTn6ZlZD5Gr5qkjLuQ9uLzMhmtw0l0oxa
	B2BMJC2GFOfyvQSUKLs2w+Uc/I6K4IhOfzWiOqkbyR5PwESr43U4qB76WeaqIiel8ZtUaF+iYoo
	V2vXFf7ATiMYM52raIJ93jf5xkADAjmybGcig5GHlc6JcS1SXjgenJbhsHKUO9omQgVCw2vvBrj
	XEpzJmRlb6A46IpHRMMuVaOJCIhS9/YiNq6PRygfcrHOGxDbSB4hxAOvR+OpPbl4k=
X-Received: by 2002:a05:690e:1c1e:b0:67b:e4a0:30b with SMTP id 956f58d0204a3-6802db06e38mr1540225d50.31.1796828950735;
        Wed, 09 Dec 2026 07:09:10 -0800 (PST)
X-Received: by 2002:a05:690e:1c1e:b0:67b:e4a0:30b with SMTP id 956f58d0204a3-6802db06e38mr1540188d50.31.1796828950287;
        Wed, 09 Dec 2026 07:09:10 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.09.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:09:09 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:08:40 +0100
Subject: [PATCH v25 08/11] crypto: qce - Use existing devres APIs in
 devm_qce_dma_request()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-qcom-qce-cmd-descr-v25-8-06fa78ed43f7@oss.qualcomm.com>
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
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2353;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=eR8ZEiNqz5up/3ZWp0sRYz47U60mEAtP5V5AM3zIE/c=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW79A1KbtHTwAZ+hYgmVkooDxIBJBGY1A1f1T
 lO1ihpG9GKJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/QAKCRAFnS7L/zaE
 wySrD/4nWpNYLC/3HGo79JRvmHqP1E6Fj8yh9Y5IVdA7IzSaLi50ROMBKj37drMWxrSE7HWUDYW
 1p4yUUIJ6fngAya2lcZvLbNj+sJ4pV89VNFq38cf6mPFVz35m08wE0Yv62c6DkoJqpnMjB8HhH5
 6JTbUvdpynZb+Q0x29rb3MjH8s3S54VdIlnQk+yhRjiZhqQZLzP8n2VoUnCsnGwU5z6n9jCZ4Yh
 JF13M8U3Ox6A/slBV+36RPLkE3MIQAnbsCc4abthy9sKotxnWw5/kOmPlI3ZV6W+DiPAe8DJ21a
 opW5iy6ghDi0h8XImdGtcTE6MJ1MbpLie4hM9L2YG5yIRqkPysptzm+wzo032fFWL4Dj+VSX1z1
 ZiAdk/npQZ8+b4jB7HdfLg5dDzDTFBFQa73vecBa1JZxRoKJrgPGQYhebadalkHLfr1NSWAZvb8
 6Bsygb1NYHfisbyFX+d4IuPsqnGnyDAsb+OeDQPls7Ha7/PtR8fti0oHKC8Hw0b5yN2ARnUL4t/
 16k1WLAnI7kKv/SW9UPmVlM4GovqmUaqRhvjgfabvQkxbVNxqzDRPUjpt1/PAe+Gs7FB0ZgrbF1
 XgEuqzOtaLQ4dfu9axA2Tqa95f4n1i1lbT34BQcpwP5kUq94rx+8NXYwrLuSiSfaNWoSx2lsDG8
 repAsNEU+bAWMlQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: WenU1wzfaakzStAyaTRMIkd4vjSoOcKr
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b196f17 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=r78XHnC5kAO70zNBxnsA:9 a=QEXdDO2ut3YA:10
 a=MFSWADHSvvjO3QEy5MdX:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXwMOcsnUWyxrg
 6k6A815zlZ+L6ZsLujjA7PXs9Fk96C0inwRJ6CVgCCg6qULIoYe440PXMvTDoRSv/V41YgFZfLa
 khWmNyw1jO+3MU3RT22VV2P5eauuVyQ=
X-Proofpoint-ORIG-GUID: WenU1wzfaakzStAyaTRMIkd4vjSoOcKr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX46BLkgOTIw/o
 YGaWjUwUGDqsR/KDGQ8rqSTz9UpiX6qlTOOi7Q1VvHnItS1t4SJD7G1YMaGyBLMAEUtruxB35KM
 09DmKinxgecV7FElmTZgUuH0SqxywFIpb/jcz6hwVqHvjAcZCt+ASgO9qz1kXFmy9+yEGAQSqD+
 ex5ssgXEWoaGe3HJeSNYwDbr0mtBjn/tb2RtNBN1ipGTTh3GoKYk+Lkiz9u3OFNs7d2bGKZpxxl
 krheXK6OcvLP9Sm+BwLeJ+7DL3t7Fhsoe5Sf6vxUeH/5PBYjMvaY5P/3ei+xhcwj/BGem8QvONK
 jSrYXHk4lfiXWMA4vMzKiCY5PDYuFKXjVr30LXjx2wiMnTZcWhUeWGER4HPrbinEWYOUCSbJVBJ
 ZBrE+kgu8wRk0oWAXB2KbFDkf616Uzu+/PlenVqXCcTKBeQpixGRy7AcsXS6Sa9X/d7FtjliZem
 eMrZuGeGSRDS9KESQaw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090057
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_070913_404158_0EB2230E 
X-CRM114-Status: GOOD (  14.55  )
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

Switch to devm_kmalloc() and devm_dma_alloc_chan() in
devm_qce_dma_request(). This allows us to drop two labels, the release
devres action and shrink the function.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/crypto/qce/dma.c | 41 ++++++++++-------------------------------
 1 file changed, 10 insertions(+), 31 deletions(-)

diff --git a/drivers/crypto/qce/dma.c b/drivers/crypto/qce/dma.c
index 99ce93eac4d6e0327ec0eaa29cec206a3eb33c1d..e424986f6040fe8ab705d5b15e14d110b349bc06 100644
--- a/drivers/crypto/qce/dma.c
+++ b/drivers/crypto/qce/dma.c
@@ -12,47 +12,26 @@
 
 #define QCE_IGNORE_BUF_SZ		(2 * QCE_BAM_BURST_SIZE)
 
-static void qce_dma_release(void *data)
-{
-	struct qce_dma_data *dma = data;
-
-	dma_release_channel(dma->txchan);
-	dma_release_channel(dma->rxchan);
-	kfree(dma->result_buf);
-}
-
 int devm_qce_dma_request(struct qce_device *qce)
 {
 	struct qce_dma_data *dma = &qce->dma;
 	struct device *dev = qce->dev;
-	int ret;
 
-	dma->txchan = dma_request_chan(dev, "tx");
+	dma->result_buf = devm_kmalloc(dev, QCE_RESULT_BUF_SZ + QCE_IGNORE_BUF_SZ, GFP_KERNEL);
+	if (!dma->result_buf)
+		return -ENOMEM;
+
+	dma->txchan = devm_dma_request_chan(dev, "tx");
 	if (IS_ERR(dma->txchan))
 		return dev_err_probe(dev, PTR_ERR(dma->txchan),
 				     "Failed to get TX DMA channel\n");
 
-	dma->rxchan = dma_request_chan(dev, "rx");
-	if (IS_ERR(dma->rxchan)) {
-		ret = dev_err_probe(dev, PTR_ERR(dma->rxchan),
-				    "Failed to get RX DMA channel\n");
-		goto error_rx;
-	}
-
-	dma->result_buf = kmalloc(QCE_RESULT_BUF_SZ + QCE_IGNORE_BUF_SZ,
-				  GFP_KERNEL);
-	if (!dma->result_buf) {
-		ret = -ENOMEM;
-		goto error_nomem;
-	}
+	dma->rxchan = devm_dma_request_chan(dev, "rx");
+	if (IS_ERR(dma->rxchan))
+		return dev_err_probe(dev, PTR_ERR(dma->rxchan),
+				     "Failed to get RX DMA channel\n");
 
-	return devm_add_action_or_reset(dev, qce_dma_release, dma);
-
-error_nomem:
-	dma_release_channel(dma->rxchan);
-error_rx:
-	dma_release_channel(dma->txchan);
-	return ret;
+	return 0;
 }
 
 struct scatterlist *

-- 
2.47.3


