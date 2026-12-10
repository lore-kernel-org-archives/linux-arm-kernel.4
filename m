Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B0DB606A339
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 18:00:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2vJjDa59;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jixWteGM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iDJ7yD41
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XW8NU7XB+kYWPvyawO9o4nymFwCRlXG3Im4ip6HS58g=; b=2vJjDa59JtOncP
	cAAwLlkRH0ZGuLpwKCGWqLWE4aAgymTVYTtlZaQb79gLfgM1Ne86P3QmZheqDLNBaZ5MsbpTpLvEd
	7nkQI/g6caWgKrym3JSb4NpU7DvxPHegRU9Zh+65PcrklaxcKZfW2zBWK5Pj5LA3MDC1UzdQaYhkU
	cmWk6gdUfI37fnsldMxh9L+oZfXhS1HZKFEGcM6OSkyrujy9Z1yqAlQ+i9QbdSR8UZKGM3Sc5qI1w
	ySokMl+v484W8/2uw/i0ji14snexeMSta3Scss7huZodLbdvbkk2GVUArv1TxORpaeq5KRGgo+UGf
	C7k0bgL4qE918sO3TJcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiRm-0000000GDBx-3XnA;
	Thu, 10 Dec 2026 18:00:50 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiRT-0000000GCz2-3sQP
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 18:00:38 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAD1qqd3900677
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:00:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XW8NU7XB+kYWPvyawO9o4nymFwCRlXG3Im4ip6HS58g=; b=jixWteGMkZx9gSZe
	jxqbmHoKiFue7EHnxx0Mtb41c+HCDY2DCYgfWcCcEaJFr+2lPZk8tL+oyHFxvvHl
	kn6/ErOIr3qzyJsJSVQVw20CF5oSohdskdQl6vjfh7XvAO4ToCUrIwsOo+YjZF/p
	NjYxHEVK0MPMH3oHg38USc71ffvggvu0mbd+7s2SW96ASiSG2Dlmh+IfIZDq3UI/
	7nkrjfBjgN3VQ1ijrkPZvXPoITzAQCf8MTpSPaSBEvsbC/nCF8iC0vjxJKasfG0M
	MgSkiAG1yTZSs0d+bFSQVaZHSj6HL9QANw7sz9w1hdR4AEheSRYHgoy0CKJN3lEa
	4KgXkg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjjucf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:00:30 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f053f9631cso15819165ad.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 10:00:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925630; cv=none;
        d=google.com; s=arc-20260327;
        b=UHOL62wdUMQ+rNH4vXuoPiCWPYaABRfvn3P9nty8K4cxZvsWRHGMxfQ0jGADx8+FvI
         YjK1Y+MBJJcUDH3VNcS7BzpjqrjdmtLmXhlvmZvtcrFtl9JqiGHbLFq0beF9iUAOs8Lk
         6DQ6yOwTZO00EXWcFan2Ab7+CVk1rVCrtXJMs1gXOylJ3+icHMTrVThTm+ikrvJfAxhz
         JXnqtubaZmsQ3ewgowULVZGnUrTqi6rLqGw+xsQKavOVx4oMQ5sjZahOCV4TL2zg+vEE
         mrjbuZpuHQ+jf/m8HQezQuxxm42qraWWc4nmNNwIE5xPJapsuySfm7GxqGDGZQjlrOex
         gUkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XW8NU7XB+kYWPvyawO9o4nymFwCRlXG3Im4ip6HS58g=;
        fh=tMAyt+g2eyOeYAhBnqqBvXHMKfDI0VB9KsBKzEEkvA4=;
        b=rJWyBHkQiYmGjVvNacMftzy8hN6M1pOr2xAVVOYD2sxUacruN0BMwbp7cjdJS9/0Be
         rk0ZjmKMTuyZBPgcNo75wrrN+0qGYcAA7N6o/hYoI9+Je7KqN7UVtDhrlgvEXMu6vhrV
         wdyV/cUeTIcY74PC5JkHiwguUINpdgg0MX6JRb+ymuxffnABdnzTM/qrl+VxiLFDL+if
         er5R9RmVDbEQ2nDFjkB0psPwzM4uuwFxWB1dRsDCfOq5qvQwoCuW4GV4lPL1xfXwb2y7
         Qar8j3RHgTuz9yYKR/YdoQ0IgRQbvFSBVzWBHM4ubyc/rAy0H8278+W9D7ywUoC7xsZJ
         h0Zg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925630; x=1797530430; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XW8NU7XB+kYWPvyawO9o4nymFwCRlXG3Im4ip6HS58g=;
        b=iDJ7yD41XAES2v6rwUmEen+BH0KBoY+PIVBaXFQwvjdmFs1wc4WhyEkBG+ahpCOE2t
         fpiUCVZ+lRxVQ0P/YTWuG/6NE72f+RpVapyk/UwmlOX+HQn8ckfN5fex3pzcSTKrX8GO
         pkT37LVd2fSbe9Pj/tnnjIF+9Mwqwi5B8fTBDFPZZ5kVYCiODtscu17aUGZtSiu55pxq
         UCVRCjrxGgmvxpFaod23qoL61vEFGngdFApf2/YHAbe2Bx/Hofjhrat7v/B9UcJ6edBO
         oAJBnZzyR53qQaO+7VnUbPa76hKxjxYJzEV+/8q1X9ZcTlTR+a2M9iXwk9cU4SRTw32T
         FdDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925630; x=1797530430;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XW8NU7XB+kYWPvyawO9o4nymFwCRlXG3Im4ip6HS58g=;
        b=Zy0c5rC4dSfp72oNRkZoVThABDM+bOgIc7IG7AcQ+Kh6ZoUbkzOnrd0B8RByIIetKH
         aUQImybYj//DtTUtA5hH9MGmUHUXTB+mooc5ntjfV3XJ6uBmWE5KYsGkK5J+GQhy+nZQ
         W2kLq9aJ+nzA2E+8KfCupiq3s+h43e/Y6OSUT3DLpFmsv1gJ+220jAHLYMBsddiHYOks
         zxCvjlZyxOhYXNZ3ieJgINtH1bw2KVMElX2XV9e5M2fDImrZ9vxgA5J2Ua2urcGlkJ3z
         oVBVpo9X65Y50f7wh3ORRZYsLB3YlRpFS5xTyF1jnNWacCN9tsHQVnSW6ZNH/P8hl80y
         NUhg==
X-Forwarded-Encrypted: i=1; AL+hErGAjQS33Qw3tt9HTkU8i+/rwIoKAThbv8702zhmvykaBbhbD74cmA4OC/jtLXCBk2mHpfxXWLbk7zfyYRc+KOeU@lists.infradead.org
X-Gm-Message-State: AB4q+uEbMJ+4dU3pS3dj8eFi/5NVa9tEjbKEq4YYjtWp9CKyiyRu8Y84
	aPEKx5R1WIKNzBuRakIuos3I4+brnVjkV+CQlYeKmAUEzY+nvRuJHKivdsCV6O71ebvyOfYantb
	+Tjfq4bki5oRmRlnK0/w2k5EeTQKtiQcufk4xSiUjc6kFEd/lBHTsh159yzxM2hgbiu/1P894QE
	6MR1ZSa+dsFVp+uFx0d3NAXszRoVt11bzzqXtxoQSSPuLa3ipUuSXn
X-Gm-Gg: AZFdTZeizg+eTTuERZonneHz0cwe001d49t9niTmA6b5gk61pAHH5OqgNLH26qmZBQL
	vRK6JpBmJYXhlawB+GwykmdoQIvnfP2TBg+eKLZZWAyCAS5OiKe/juP9hCrunshtGC8Ee/1KjX1
	Ks0dW1hAwQWLd3egRdvEvvK0F2M90MjYLEcCD3Yd2SiwBnkLm8FdhCVZW3XQ==
X-Received: by 2002:a17:902:ebcd:b0:2ec:ff7f:6f8 with SMTP id d9443c01a7336-2f47ba1059amr1488175ad.57.1796925629820;
        Thu, 10 Dec 2026 10:00:29 -0800 (PST)
X-Received: by 2002:a17:902:ebcd:b0:2ec:ff7f:6f8 with SMTP id
 d9443c01a7336-2f47ba1059amr1487565ad.57.1796925628678; Thu, 10 Dec 2026
 10:00:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127113326.390398-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261127113326.390398-1-202300460064@mail.sdu.edu.cn>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:16 +0100
X-Gm-Features: Aa3M54qANPZWrmiULoUbKF35spUIvYumfwhcrWnSLgcBkZBvCMokpMxgR-GAlI8
Message-ID: <CAPx+jO9_Y76WSk86yOBKD9TrFXxWdpkYK3v-iPpE=FOt+DuXbg@mail.gmail.com>
Subject: Re: [PATCH 0/2] pmdomain: amlogic: Add teardown for EE and secure
 power domains
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: ulfh@kernel.org, neil.armstrong@linaro.org, khilman@baylibre.com,
        jianxin.pan@amlogic.com, jbrunet@baylibre.com,
        martin.blumenstingl@googlemail.com, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-amlogic@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: y_L4_5EB2AhOUK0T90siE6kypAYjHuy0
X-Proofpoint-ORIG-GUID: y_L4_5EB2AhOUK0T90siE6kypAYjHuy0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfXz+Xy4Esa+SpC
 2oGWIPW3H4VL/Oe/k6PfoYluCbjwaFHjF0F0sMPuZAV6ILUhxNUrg0V9TQB5lym+BcW17sOEshz
 fo7XUJWkXqgLAnbt2/BLWlmS04t6ZsE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfXyO4SbXGzrxwE
 055gs3J775bmMP3wbB3/Knh6z8fYFzeE39LNRmIfgcvNaAxpSPZp5DJDEchrNOoRRffEnoyWEu1
 t53q43Ktmy+R1n0h6uyqZLvAA0W4118AjzfN/Zx6B4+jEgkicYikXbKIssIc1z0Dn6CGpy67npD
 PtIigONnmpMUY80LgHKl/4pKKsjq+OpcPdNq9NEYXXxQx7SAzQkRdDINnGGREcLDKc2p3nYd7mq
 Wh2D7KWvFI30jVcp+POj+PwEsxxBCM4WOywPq3BYMI20V8/dVv8cG+rPM24W7i/8FK3gI/o5mo5
 Kr9+XP/bwPLYUif/yBAer2Ne7N8JBg+CvIXMPb4BqBY4+bNbVhYQV9kbaegWXz8wNRqkx3h+fIT
 d9RRt23Rw+q1B9FABdNxNncHOdgaFeeZip6/4ABmHKavylS7DnJP8gY5YnOl72hBEFrWlvkGxL0
 lx4fiEmpiiYTYRUyAHw==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1ae8be cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=u168348wJpTsx5GmCvMA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_100032_073322_1010A8F6 
X-CRM114-Status: GOOD (  10.95  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 12:33=E2=80=AFPM Tian Xuechen
<202300460064@mail.sdu.edu.cn> wrote:
>
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>
> Unregister the domains published by the EE and secure power controllers
> during removal.
>
> Tian Xuechen (2):
>   pmdomain: amlogic: Tear down EE domains and their OF provider
>   pmdomain: amlogic: Tear down secure domains and their OF provider
>
> base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5

Applied for next, thanks!

Note that Sashiko had some thoughts about clks not being gated in the
probe error path and unbind. I think that deserves a separate patch
though.

Kind regards
Uffe

