Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6704606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 03:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NvkxfHE9;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pX0cSE39;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bMXj2ZqU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pCBYoV8XcBfYHqXmJzrtih+F8Y0rv++K/9Sk2V/tum4=; b=NvkxfHE9leer2/e32Nh76GBaav
	IA47qw1ZY68HVjfDzUskxwnzLi3jwjdALSfIOBnSATvE7fLkMtE3vUkobmoswYFRKnOfBVAEfKsBu
	mZ48Cer7cIlp6kOaC5vxLD7LEeOggTx1x7zZSqd37HVAqEtIPSyNMiiuSfq1rbYuSA/B7Tmehv1Fk
	KO4ndE9JzghfF6VgsgVkVoOQVI0/gEGd91NpcmmKt6SNNmGlvwL/a110A3XyKWwNSnOhQYpUUPNN+
	qUsQY/I822tgO8PiNgLvgpWtFs8MwUWTwr3FCwxfwiXsrXbjGC+WAOdKd/OMEc3ONsCoAzw5vaJ9o
	ov53F0UA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgZfZ-0000000ENcP-0Hq8;
	Thu, 24 Dec 2026 03:39:09 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgZfW-0000000ENc4-3C45
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 03:39:07 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO1aH4J958649
	for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 03:39:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=pCBYoV8XcBfYHqXmJzrtih+F
	8Y0rv++K/9Sk2V/tum4=; b=pX0cSE398qsYm8cwqHCUlKduRI0s/QPyW6TaPaHT
	OqHNFBO4+jncGm1tN+qOkifyPW6uJTTqmzgKJ8Ojx/KXKr/y44CbGA1s8kiAj2Tf
	tTmSXDwIOJvh9TlO3ugL69VnO7Iu6N9AXLwgM15hCNTadHsQpXbwfUPLpilm/VaI
	JgWUZmH3G3ZOijgPjx6nwu0MZ+wTBLnos9bH96NfeumrK6tgLvLWllbYBMiGWqyC
	8BIlgYEnWzNhXxL1OzuR3QurqHSZj5KSodkFojkn2usGAYZ8fmyhpyjKtK4kKNGc
	mqt+nj32soIHsGSXy219mznk/n89WRv1uPR0tVKJRkdxuw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrrpd8g28-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 03:39:05 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-953fd87160fso273017985a.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 19:39:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798083545; x=1798688345; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pCBYoV8XcBfYHqXmJzrtih+F8Y0rv++K/9Sk2V/tum4=;
        b=bMXj2ZqUQd06PktT/xzrcw/lmjrmmdXOy5gwHpu51XEH8z+UKlUL+7wR+ZK0sSl5k4
         HSHiMQGjaqOxUMYJTs6KLJSFE+CZdPPolWrzwN0GZDRCqc33rzatXKCFwsZFGYZHjxC6
         /WbuTQX2zhQvpkNi91J3A9rbiIk8397OLQWjjkEXOEV3pqlNdGLV9rK2Oqq2Qs3TM+Wk
         PYN9OBGemBiJ0876FOvvkGlPX10PWsZJMTVKPxEm3OAIa3KgDc10bOwENm/tOFB4Hn5u
         Cy+MjFydZ/qucTU1bE22B0ceBC0GuTSVPWWXJ4mEqQFK4s+I/DvtNfZLFmetta3lf/MI
         f+5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798083545; x=1798688345;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pCBYoV8XcBfYHqXmJzrtih+F8Y0rv++K/9Sk2V/tum4=;
        b=oq42UXtznk5Tnjo9EgLTH0uMr+d2Raw9Qggc/pJddrI8zvufVg14uwUO+1SC2aGZK9
         737gZ3O0tttknzqyvheRzqpydsHd/vzaY0d2H1mW045KCz3yzqGrJS/fa2bbcQdwSGWy
         uSAIVNbpWQ2RPNJTKOtHOVwgEhJQo6u01yr25JqMoyrbU8RMRpXiKj9fsnb0+TiyTFgv
         DzhPxvFDE8jYoVgifX7BwbD6LQs+FrZz615Ifrkmq9vaDVdkGdXyNr44bYskOLd2SF3c
         YdVrs2CAAab4WHx3VFntQPFvjTC9PyT4d3nb5Vu6KMwE3GUZu7t7UElpKH2VB/wfFrji
         Nceg==
X-Forwarded-Encrypted: i=1; AL+hErHFETwjKUwpOtUjGi9Bf9aX/ClEzSfUXycZGUBZjIRgIMGiNI8lMzBCdRtkPrf4sLMDWplCG1w/xs5C6RPGV9xX@lists.infradead.org
X-Gm-Message-State: AB4q+uF2NJZ/ayeRVzJzPek1ArT9+ObG8CjGfJqdnoRqtNhctMH6zrRx
	4rtMoPofHsw6GYxwhjqus995v1hchzPJot+7Ol6BVyTRpHARNsXyiBCtmwLP89sq78LePDB25pn
	0dVI1ar4AmUG7DgafaYcSHAZf1sZPKtrD2tKyxc+X20ZEDxQImOMXfPqETs7mCWQvEC4sKXtIfR
	PlGA==
X-Gm-Gg: AZFdTZcSzSWyGFr/zUz8Qo/xwAh3js9lTeCZOWldCDm+0T/FcAP33/VK+BtmjfzeCgD
	/2dfDjw8hN6320xFuSA6lErcPGcvwzhU4D5KEo7BsJUFmLOxgDboQdfgzVOvNdqB36kGeeKbnPv
	13+NjcSjzGMwOc0URUpBBntTpty4rbvZo2759SYOYpagp/s+JMunCVZZPI6Ehb4R0l7a9TZJsGl
	pNJrYunJD5d0nuY2PFX0NPeMNEmlxjfvQrXKmqnBH9uZHbJLRtezrbg5Dpb/1YsB+McbnT/sqBq
	p85KwZ2nyY5Rsovz1ZzrO3mYPS8ghQGwu6PH1S/tRgwi8bXP+b5Z4g4zBfiQCtqIPBxetEkfS8/
	6k2ZEMHq2/27sy1oxYGuKuRcbhhmTBgS19mhOU47NsMqiGoguQVnmzfKsSQ6yMHXPN1ibV/7EGQ
	ITHkEh05tIueULU2Mq1CjphHnWhXUdDm64aJ04AuIjjuIICZwkeCFEuZSm8kqZfrN9+z8HscGq
X-Received: by 2002:a05:620a:5405:20b0:94a:d25c:ac3b with SMTP id af79cd13be357-9562cab866dmr1072658985a.81.1798083544682;
        Wed, 23 Dec 2026 19:39:04 -0800 (PST)
X-Received: by 2002:a05:620a:5405:20b0:94a:d25c:ac3b with SMTP id af79cd13be357-9562cab866dmr1072657185a.81.1798083544107;
        Wed, 23 Dec 2026 19:39:04 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5869dfe4csm2470522e87.39.2026.12.23.19.39.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:39:02 -0800 (PST)
Date: Thu, 24 Dec 2026 05:39:01 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: James Clark <james.clark@linaro.org>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>
Subject: Re: [PATCH] arm64: defconfig: enable the CoreSight ETM4x driver
Message-ID: <fgjlurcvspc5gksa43qrtebvsdfyttycp7bxo5wpf4zmmrnpyl@joqkfawfrf2x>
References: <20261217-defconfig-etm4x-v1-1-f4b32cf52fd2@oss.qualcomm.com>
 <d4936196-358c-4326-b8b5-8fcb8b49b1f7@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d4936196-358c-4326-b8b5-8fcb8b49b1f7@linaro.org>
X-Proofpoint-ORIG-GUID: Fx8mNmX8A_oa7vfuia3rCdui3lPgE52q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAxNCBTYWx0ZWRfX3WwBov2qqllj
 pYBNKor84pM2dUZqo6kwcsddFVK4SAl+S3Wsip2icMfmHx6i9x5YhbHR2x38CGZ/vPg9JOM2xYQ
 cZ0b4ya9w7o2u627WYsNXwTEN5QHsZtjEBCBOI1ZlFa/2upovTfz0W3xOIQNqQ7Zt51KtJ9y0Fv
 hOPrTnyUw30kvqXzSQteMvcj7ZqcR6CmiB89QRRQ9Xn0W+R19gJdEcDqkLE3I89tUmS0rAOFXuf
 4Ueas608sWwiY0WIuK/LqV45zJR0oaAxMNc64Lk83/C4Qe3ojvINKj0JW0dKBHmBZjA9Y027O//
 zv5Xx9esmr40lICAuZp96R9HLiyPH4dx1m1WFHfay66cNYqrYM6hfhJNglELnVEyA4Ehxx57Mgv
 A3/egtwVoTkp1AqU1AW6vGXxwOjoDQLT4duAATAUcoFZF1kPK0x+3kvPH8vf7qv4qsM7cjYTVgA
 Jklk3g+1X8MDYx0tzFg==
X-Authority-Analysis: v=2.4 cv=ALtcAUhV c=1 sm=1 tr=0 ts=6b2c93d9 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=c7Jtw1WQN75viMHN_gkA:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAxNCBTYWx0ZWRfX5YqBDUQpbYiR
 S5j0DfUMyTi8RzfgkxacGizSxU9lNtDJroFKiELLbyMcj84diH1Hy6DfcS60mN+Vdme+11F/U2b
 qR0PVFTVGp3l5ylt7jqQeVa/0X8vc84=
X-Proofpoint-GUID: Fx8mNmX8A_oa7vfuia3rCdui3lPgE52q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 malwarescore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240014
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_193906_806590_C5190702 
X-CRM114-Status: GOOD (  25.79  )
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 01:41:26PM +0000, James Clark wrote:
> 
> 
> On 17/12/2026 12:44, Dmitry Baryshkov wrote:
> > The ETE of the CPUs on Qualcomm SM8450 and SM8650 is described in their
> > device trees, but defconfig doesn't build its driver, while it builds
> > the rest of CoreSight.
> > 
> > Enable it as a module, like the other CoreSight drivers.
> > 
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >   arch/arm64/configs/defconfig | 1 +
> >   1 file changed, 1 insertion(+)
> > 
> > diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
> > index b1d57aa26cff..ddd054bae0da 100644
> > --- a/arch/arm64/configs/defconfig
> > +++ b/arch/arm64/configs/defconfig
> > @@ -1840,6 +1840,7 @@ CONFIG_CORESIGHT_LINK_AND_SINK_TMC=m
> >   CONFIG_CORESIGHT_CATU=m
> >   CONFIG_CORESIGHT_SINK_TPIU=m
> >   CONFIG_CORESIGHT_SINK_ETBV10=m
> > +CONFIG_CORESIGHT_SOURCE_ETM4X=m
> 
> Hi Dmitry,
> 
> This selects PID_IN_CONTEXTIDR which technically has a performance overhead
> and isn't desirable in defconfig.
> 
> Now that we have ordered decoding [1], when using ETE with virtual
> timestamps, PID_IN_CONTEXTIDR shouldn't be required anymore. We planned to
> make a change to add a new config that separates ETE from ETM4 +
> PID_IN_CONTEXTIDR and put the new ETE config in defconfig. Coincidentally I
> started working on that today, so if you don't mind waiting for it we can
> drop your change.

Sure. Thanks for the explanation, let's drop this patch.

-- 
With best wishes
Dmitry

