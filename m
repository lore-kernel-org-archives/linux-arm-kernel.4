Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE5F2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 18:20:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P4MEwicY;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M6+FyZ79;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OprqAvbg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2zJOL2rQc/C8+r1gp1HehvgJOzBG+kFMQJQoc3P9fmk=; b=P4MEwicY0RzEenognPpQHK2ptk
	VzxXUypDqEiQFNILR0ZaQL3bVNkq/dct2aTsX6kvSBTkPVgmZgzfq62MHN+DBFd+fcY7ahFMI3qND
	8Z5Xs2cAPtxt8X4kSBX+W89EiX+GVk6sVwvBaMF7cE5I6nEy4GynAF1Cr3G3+fkn7odagZcfT3KPp
	4FKQMc97t2esHvYds+P7CB6Xa19zPxcrwlyhyeu+99IdkflQ2bjafnAsZqdfvlWUziI/TKQ2we/QH
	5zE3Gm1t5wH+UySdEKUG/dQnBYhMlhsozhtzHEElS2qTMSxCdpNmHQ2VYNLUP2nWFZa5YZgJkr6xm
	GdSjFcrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMHV-0000000CxLI-3luy;
	Wed, 09 Dec 2026 18:20:45 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMHT-0000000CxKx-0n9b
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 18:20:44 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9H5rmd2749077
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 18:20:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=2zJOL2rQc/C8+r1gp1HehvgJ
	OzBG+kFMQJQoc3P9fmk=; b=M6+FyZ790NWVY0TEyu3d6NR+KnwXt0ahyl1HwyG8
	wvikxHWjXmBFe4BUUn0serbXpec/rxLNEnvb/TY18gKZyqwVgsxbqfcZx7Bzunvp
	H2w4aFXLRox9Olbg4IHL1+YWT2LjsK5OI9v3VrO7JYtIO1jCH2R254s79kUGIrrw
	CH+ur+B1hjmMeL9nnul78Y3Q+CIMtY2Ej/GxoN2qFAb82iRkh0DjPhmlmM0BYTnp
	Z8jYa+qKjsU983nvEqYDE5mWRvtpbw7ks/TdI1qfVCl7VYeC6kM02aNDE90xKP4s
	qDS8ZlX9O9hEDp+efd+4oG7BxNsMNH8T7ng/uKgL3b01Sw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3b8fsp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 18:20:42 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55daa76673aso28199571cf.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 10:20:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796840441; x=1797445241; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2zJOL2rQc/C8+r1gp1HehvgJOzBG+kFMQJQoc3P9fmk=;
        b=OprqAvbgfsPooT6jItxOQ3d6QM9twVcrREaPyLuaheNnnn93CTwKRCnVa57hyM1tjX
         ovJwTMCCW9zPPBH7COS0dzs70IsVVLWT3cLflAyq6+8JpbYMdFOiydowqx2pCr9ws1a2
         LXCLwpvRKp2uhXgqUpd9QUV6Lp2dUhn1DzSI5T8BJFdvijliJuQC7Ztv8u/kvz/MMJyq
         jR4Lrh9/se5AIjxiA4GnNKVgD9gsgFpAnXaK+PhTOiCP++e0sPLspVDP1bu1bXhz2Gr8
         jljEGUVsR5VSiOEhsKkH1V3/eB1puUXb1ZLtx84rGJj5nOndNb3LV3mv9jKP5lzhmQmz
         P1Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840441; x=1797445241;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2zJOL2rQc/C8+r1gp1HehvgJOzBG+kFMQJQoc3P9fmk=;
        b=iI055+HHPhI28n3hVSUZNAOitFaaRAjqI7IhDPFwT3ZMx/Cfy43D4RweyNhUpj8p7h
         mVPpvYreRfOjqXoAWE650M2QFWM5PeGTTKPqb5abJewAYig3U+Lzj0blz8XWqQGvStQA
         5r35LN6/4yFX7KT1V9fVoNgfh7dtqm1cPWpGGo5YuxunB0OElnqxIrM/qIs7H7gCgtZ9
         AOsrgvYermRFexQRYHivOLWP0Mj6M0ntjo1HQxpsubseuacJ8TNQt/tds6/nOq0nvGr+
         +gjj/nH4v4Z4Ac15nXtWOgUgK8uNoynH8fPyPmMiIPQuVohzMUThgD8I0WLIr7b08RHd
         fBOQ==
X-Forwarded-Encrypted: i=1; AL+hErEd5P9UMPLBoJRhqxYj/c2po2RK8nIbB5j4QAWjiIAm5/EBcHRGQi0g70YEnB5lk841AdSG9RKd5b7Gtv5bXFi1@lists.infradead.org
X-Gm-Message-State: APuU4Z+vSn0wB6i9Bp5satjFx2fkUezRZolDMII+Ocflx9ibCrRIrl0K
	9D6DhSxbjrqh+Nbb4Tgo0RX0uvqc5X21+hCog2UODRlVZAZlb9GGLRrz/8YRJJXEyiCXpgysYBa
	TLg3XtFkAImJUtKdrbUatcJHItDNScyurPl83BCd5DqUMZDErWWE3Bmb9DJnR4x00kERLy4seCv
	sE+A==
X-Gm-Gg: AZFdTZeWRiTmMli5X1TOygnNdwXcBnA0a2haiwVaQB3GmDWw3j0S1zbPEjBm6FC2coB
	CBUhF3YSon0vLj7wPCSH8epHUQ0n6602IAu+iNsZWyZbVcvRCgiu8dVWFrtP9iEeizyq6G766Ke
	aP/9KBO5pIo02uEt0RTQHUMevWzqBhqqOXeYOU2X1wpGmSKhSfdXMS/ooJThjD7WlhmwzftTYPZ
	CUMj0OILW2IqHBS/kIGXua2na6PnGM8iBIz4UJkd54lMcMLlvVObUsHzo8vjqtXYkM4f9o0bQyg
	TMlgq7kpxbrO3KHEotT8SSW9p+ga9lo8iJP09D870uNlEVCfxVxb74QnKd4ljwJEbN/AK1+PpFY
	p83LYIPue5k9VUgNQ2TcifNYt4HkLY4YS0xhw5paFAUui4xH5tEs8vS7DlxpfVdRHpq10
X-Received: by 2002:a05:622a:5a1b:b0:537:a19c:6e5f with SMTP id d75a77b69052e-55e7da4ddabmr49800341cf.28.1796840441434;
        Wed, 09 Dec 2026 10:20:41 -0800 (PST)
X-Received: by 2002:a05:622a:5a1b:b0:537:a19c:6e5f with SMTP id d75a77b69052e-55e7da4ddabmr49795521cf.28.1796840437026;
        Wed, 09 Dec 2026 10:20:37 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:7d20:e20f:a77f:4ef7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a019dfdsm4725445e9.8.2026.12.09.10.20.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:20:36 -0800 (PST)
Date: Wed, 9 Dec 2026 19:20:34 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>, Anson Huang <Anson.Huang@nxp.com>,
        linux-pm@vger.kernel.org, imx@lists.linux.dev,
        linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] thermal/drivers/imx8mm: Keep the clock on until the
 zones are unregistered
Message-ID: <axmb8kAjxZyZnas4@mai.linaro.org>
References: <20261129-s2p-d97-v1-1-c47a189e6e64@mbzuai.ac.ae>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129-s2p-d97-v1-1-c47a189e6e64@mbzuai.ac.ae>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2OSBTYWx0ZWRfX+AlpVUez6Ow0
 DFbySeqKlDFWQPBADDnSH17LNKvzt0sjubtCaTec8IEROvTwazHvOXUUAaE6wKsyu5ytsVBaNQm
 ZJic9+sIuFizqCmhbw/rR7NyMNEEZE8=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b199bfa cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=2dsKMHFgGmlpokZS:21 a=xqWC_Br6kY4A:10
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=Wbf5JI4BniaHpRA3yckA:9 a=CjuIK1q_8ugA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: lkU0rE17CZw0wO-ePYJceDeknsYNYOPj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2OSBTYWx0ZWRfX73H+mAYIjfCs
 ZrZ1V/DgUXF3ASt8iJUd+bivJXnZUNR4aL6foJfULoJY1y1IA9k6kS9O5V+VkxeBse0PGk5mPd8
 36yQ5pNqSEhxpTzyYiHJoT1yDJ9prmWRz0TFx6VNF7NrFXiWy3TeOwTOMZHAEx+iyh46oJ61XCR
 Vxl83FpzeXOX7fD1yV1OeaK0XJiI+ggXJq6ujbvaCufLguTblQjJ3bSvpHD29++4hs1bm7dUmD6
 f/Fn/hsUclOZcwYsY6zCiQa0JCIWx7ZAP2H5E3gTCn5wnc8rPUdaFGreO9I0FhtfzIe/s8l3HCK
 xZbie/a6CqoBWdxjBLjHnZFbZ2omBjwpJg7QeElmRpWHJvRUUGLKM/whOAcPpbDgu6/+zwfFpD1
 wGen+a1lrZU9eCMjivE+Osvj9aS1kg+JW2H0dSKgr0lQEnFlqKEd3xof4x67ScyhuwjVaouGAYx
 8p4Cf15Mj/+ua6YzF0A==
X-Proofpoint-ORIG-GUID: lkU0rE17CZw0wO-ePYJceDeknsYNYOPj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090069
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_102043_454213_67081614 
X-CRM114-Status: GOOD (  18.56  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 11:31:13AM +0400, Arina Kharlamova wrote:
> The thermal zones are registered with devm_thermal_of_zone_register(),
> but the TMU clock is enabled by hand and disabled in remove(). devres
> unregisters the zones only after remove() has returned, so in that
> window the polling work or a sysfs read of the temperature can still
> call tmu_get_temp() and read TRITSR with the clock gated. The same
> happens on the probe error path after the zones are registered.
> 
> Get the clock with devm_clk_get_enabled(). It is acquired before the
> zones, so devres disables it after they are gone, and the manual
> disables in remove() and on the error path can go.
> 
> Fixes: 5eed800a6811 ("thermal: imx8mm: Add support for i.MX8MM thermal monitoring unit")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---
> Found by checks derived from the spec2patch kernel API specifications,
> with the help of an AI coding assistant (Claude); I reviewed the
> analysis and the fix.
> ---

Applied, thanks

