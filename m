Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B0D8606A685
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 11:19:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ANhXWTI0;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SmBoy7CV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ja9ylAGn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=V/rSZIj1LOSUOtzsqQ8jOdwKA9UL3emzTRihfzgDmf0=; b=ANhXWTI0hWPWmB
	uGwlKy83lIZQvjtNi8RXrGQGcBzsqSqv0aqR5eDyIsffxS2w5PeMx5IZGXNl1HzJHHXIWK6fShdqv
	jxH+ex4NuuF/prFc0Ng6E4FGkeYFKYrae0pzW+BC+gUK02vv18Nz5rkZqPV66LcD5Aa24yrSIZUBr
	JnVKoFehX6+/UZFI9KGOmsfJDomsJzeArhlIi+6RundR/1/9xS1/wZF0coRZ8B4tkXPD5G3HQT6CY
	gnRDQax36O/p4GARLZY0EGt+NVUbSGq7PE4QTAcHfKgYym69c4AmS+WeYBB1I1FXwRB7hgtbl1dUK
	ZK+vwilEjLqOZF2ugvzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd457-00000007Jp8-0bc5;
	Mon, 14 Dec 2026 11:19:01 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd44p-00000007JdX-0IYY
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 11:18:44 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHKp63307659
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 11:18:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	V/rSZIj1LOSUOtzsqQ8jOdwKA9UL3emzTRihfzgDmf0=; b=SmBoy7CVyZTxMShi
	dDoqCescBq5weD7oaXy+NG/V1u7fuiSQQtWQVki35xWpGCr6GvtqtV3gfp4Q45om
	WJFn1+4ik08ruNwlvfPn7apLpeXMAB59s7ohyLZC4gQVyWA4je/m66cS/z/Wl38t
	dMpLhK1H7bJGYkwdF3mQ6CpBVLgQKnq0hLB4pJ5Zhh6zQa46BiOrZHATUCFuzu7k
	1iaYAqLlezYzsugkNlxfmN9qs4KpTQRDYVRPzgM0Jl9nYpzouy73s8F0zluNZoVa
	4ZcqAVjiuzi6JQporpQTuLse5A5TwYsVNvPZQMwLTuum3vXjA6GxK0Q0pq3ngxCH
	vCqEww==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd98j2b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 11:18:42 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e171e35d7so458514241.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 03:18:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247122; x=1797851922; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V/rSZIj1LOSUOtzsqQ8jOdwKA9UL3emzTRihfzgDmf0=;
        b=ja9ylAGnI3ydwUfIcUUq3VMDvJEXk3cUxF78FJcI3Wj2V2OFIY+Nr55nzgPeCi3I/5
         Yl2YMD9CwzNmkdpbBCu1QLIYKwzbCWwZoGbsvoEhHOaN613H0X1r3gW4/ceqZ9FKNP85
         4WsRbSzm58oBqkWrdLofaQVzq9CZAjv94aJApeF9zMxbNHy5Kt8oKFayKRDdYXxDt06A
         L5ZhSZA9OjVMe902HLYzni52rVo4RqOz+10yVPFKS5piDxPCMPg/+79LUZbPmw/jWQ8H
         +XYagmMYtySh2MWeYr7TE6x+7uSsU5P3xblz/j9g2BAJus39bfl2BzL9J6+sMW/I+67q
         gbBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247122; x=1797851922;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V/rSZIj1LOSUOtzsqQ8jOdwKA9UL3emzTRihfzgDmf0=;
        b=FTqxjU7INg+CcL3ywGrtrIjDo+Lk5AmI55gYeKJKWe4+Ixh5228tD2R3eRXhaiXn8i
         W+ZxI911nP2dhKqx3goBEY0tiJ3Qtq06MPJa3kRj9am/2kkjbfX683J/z89Q5ZhJ5SUy
         AesnOC8hzZAeanGfI2weXa7kJahogJhNXKe3UDiTlpy9zzmoSnJPbwpLXFkMGed7b6qu
         ailEpSBDgOjMZJQpueXH0gjep21rINq+qECLjUZqHhY04/lmWxg13JYrAR2Nh5nSm/ch
         62UsaWiCl67YUqk/Jx4ieHdmX8dRGXoePzdhgZNuoSD119jTho4GPkZ/lz4Vaz0ABR4h
         4hkw==
X-Forwarded-Encrypted: i=1; AL+hErHxf9nYLy8UQdvji0KidDr4TTdfSlgLwAg4bFJ2VS7zhQywnYmkZGEyXsDxeocyEYbMUT5te2TsUOzGttHlwM2z@lists.infradead.org
X-Gm-Message-State: AB4q+uH3IGyZD1Qi1q30TtNJYHkItoYaZfDjpXcq/Oce0tk44kfTUGoi
	cB96G8D0vk+YxOgBuWWr5OAyeMSz4na7Y8l2BkqRPZmRH378UANewPAuf7ihEhzS5KEeG/CN6wH
	O3v7sQVt2R5crZl0taiLYbaqyE+q6fytdUhiKqbcbPeHxOJMJUpHmyRhn+4XScg5qFYWM0RmpIK
	BK6A==
X-Gm-Gg: AZFdTZeQyPru8MtCHRukfiop0qLVUhRqekS6hNE3OLSoU/xn8ip+wY038vYcfCQ/qSw
	ZNMnfjTCSOFT6ZtlWhOatKZDqiXRSWOImOZyv0lVm3fVSEjdI7AW925MuWn1BALTPem2w0Ft6wP
	V1CL7KPh2cyaJtfc1kqwcLT9V9fTxLuZC+J8d7akFAKtul/nBTwJAn55rE9LevMTX+Gwt/ZxnQ2
	50GgHP+rEEPy4T0P308CPwkV+eEjk4YsirKJaE4Cm5tZO1x8JPEiXOP1zOPsNOqo7+gefxuWrun
	suQ57fT5/d7Sku04a/ue5tXp6pSyRih65wHewiI71nOWMlb8TUYjRLpM6Bj5djNYHHq0GKtermq
	qnAXLazTn5VJmlmNnjn7o0hs+xwGcL65v8azdUJ6I5fYaayQLvnhpJN1ypqlcsPkSnu3T7PxCcH
	hvFgdY+mE4
X-Received: by 2002:a05:6102:5094:b0:7db:af8:66dd with SMTP id ada2fe7eead31-7db88cef6b9mr3034117137.18.1797247121397;
        Mon, 14 Dec 2026 03:18:41 -0800 (PST)
X-Received: by 2002:a05:6102:5094:b0:7db:af8:66dd with SMTP id ada2fe7eead31-7db88cef6b9mr3034104137.18.1797247120729;
        Mon, 14 Dec 2026 03:18:40 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a15289dsm9895417f8f.2.2026.12.14.03.18.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:18:40 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Avi Weiss <thnkslprpt@gmail.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] spmi: mtk-pmif: retain controllers for removal
Date: Mon, 14 Dec 2026 13:18:22 +0200
Message-ID: <179724681408.601956.17172843923612753260.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261028094847.764747-2-thnkslprpt@gmail.com>
References: <20261028094847.764747-2-thnkslprpt@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fd092 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=vSNd-Fa7lg0QEwYS95cA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-GUID: XtFBCQ8I_JeV4-2id5lvvuI8r_LwudFG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX2fIkrPUCkexo
 ZFTE6y+MckMJpbNKh57RjbsITaB9feEZESq5zMZtOzFzkmoNz+v8CNf9DTWzSQzwZEBIdjJLLA1
 06TQg38cIQ2odFTUV7D+yQger4O9DGvzP3jKGaD/3xQVMC/DSYsS51BLAjwnHM/hRHxfumIvHWB
 1k64e+sAE71jKM4zIZfisbuSOIvN3i40vpTVYwS370mxi/5kCunheORl8PasLNGHK5tz3kLtnNV
 5y0YSPRa7aS+RD8JlsU/po2F0gy+Pc3hEaU7pZEBCrXrh7nctJKF4yad6vVld7Zu6JsvJFL1eEt
 floUNAdT1jQVBQ9z4/iKyeej0JmoUiOBpQ1xB5eaQhsZEe8zg5N+8yssqAb//D7ciqufBEEv7UD
 SYNRbnBC3b7jbpYiGMG9bGuPf+hvfgkzIjGt/sEiEeRclxKXUgmBO6mOeEy5f+Y9tfVkDDhcsAL
 qvbCXrDvHBmGPKuG2xQ==
X-Proofpoint-ORIG-GUID: XtFBCQ8I_JeV4-2id5lvvuI8r_LwudFG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX72ML6cwdbFjK
 Sxdv5kwpDJfbAx8Q6UZKKxImor16T78Hi32H4FjjIub1khuXDprwazlkcFHiq2rsEqD2x9qcAI+
 bIT26D7pPpfMDxESW6iCtZ6g4sTOp1c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140044
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_031843_155948_D02BF18D 
X-CRM114-Status: GOOD (  11.05  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 28 Oct 2026 11:48:48 +0200, Avi Weiss wrote:
> mtk_spmi_bus_probe() stores each controller in its private pmif_bus
> rather than the parent arb->bus[] entry passed by the caller.
> mtk_spmi_remove() checks the parent entries, so it skips registered
> controllers and their IRQ and clock cleanup.
> 
> Record successfully initialized controllers in the parent array and
> recover their private bus data when removing them.
> 
> [...]

Applied, thanks!

[1/1] spmi: mtk-pmif: retain controllers for removal
      commit: 8deec6eadd7b166943673d301e1c99da5898dfd3

Best regards,
-- 

Abel


