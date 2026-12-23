Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1729606A682
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 15:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zmn3snvo;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DeE6KEZW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BHNBfd+a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Date:References:
	In-Reply-To:Subject:Cc:To:From:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TLyxIxCGsbpT6wlF5owJdXeYciI7+R+6pGmeMDhvF3Y=; b=Zmn3snvoEd90R8DBqnS6J682L5
	XFbpVaAHnwf/1HQBztgEL6dYTewE7MsM0Xsf+QS1QKvtsKjaeMkY1bZZqz/mXiZ7+7VrCMzEQLowB
	RvmfdHmynsPfhx72XDp+yhQyQh4bt+pJ26032bAEXuq66YZJ0vNCLC6gl9UkV8+p+ZO3GW5hV9qxG
	4eEELxRzNxNq5/kMkWA6bDkzF+eyp5oMF2qbi4riSMxj6ZNJA6vWbeenebgeWuEwuC5SCtHCll1Cr
	QBGtRuudXgmU1Se5SlzQc1HEz13/k3Ke+GkMB6cVnqEx2HV1qUPbl4jDNXgXCxfJDrASoLzmgT06g
	Rqc8LD7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOCg-0000000DiEK-2zpn;
	Wed, 23 Dec 2026 15:24:35 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOCc-0000000DiDw-39Mb
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 15:24:32 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCaC571159683
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 15:24:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=TLyxIxCGsbpT6wlF5owJdXeYciI7+R+6pGmeMDhvF3Y=; b=De
	E6KEZWdnqFrQQE3WZCEhwE8vEOimUtr3zJUhDLPCTcSm7syQVkWs+7/92QkUw7JI
	8umGmpQ9dw7KtQ2SE+0GXqKGNHY7LeCdsRZltWdxnBC/Aj3LXL0ydnFwF8AKRSbX
	Cc1H16G6jMgnJRyd0R1/qSXdX9l5n5F7s25AP+MI1B93hMP7dZ8AGgwFIFKVVdlG
	iZFZLCiv+nhxqqA9/OVo3tNFM3ooJszwS+JqLzp5scL+f4edF2NM2tP1mqX16QET
	mxRzmXLahGkD2netkU3OmYmLkqXVeQcv9jcx6w5GPbUkaq19pxiNUBg3NZdVccCV
	Qh+YL4HwbGhU30/k90/A==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrcc0ryt7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 15:24:30 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-681fe391925so3208137d50.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 07:24:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798039469; x=1798644269; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=TLyxIxCGsbpT6wlF5owJdXeYciI7+R+6pGmeMDhvF3Y=;
        b=BHNBfd+a5ueBqUnmmtz1UzvXenhhGQXEZ0CrcH9ygvfgyksndKhv08E5O1cmGqSFe4
         DI9HLzsoJYseJg8Tgw2CTfD87UhyVVwx/fAZfcPt2Xp4LexI9TiiiD0CYIgAi869IeuL
         1L764cMHyrK6ENLVPpZ0WXf9NJoF3O9UkHC5rleRPNWOX8PM8aQic0m9CS1UONIv0zVg
         V0FwercHklGpVtgGQGArav1HQLTQguYrEW66gmLzW7djxNPtO6Q92Y2urbl8x0YDyB6O
         rSQLUaWV5essDw9YcDorXgSEp3A1qY/nhJZK+CqCrCscTzjASlZLPlfJp0QbbkgQ06Jv
         N+0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798039469; x=1798644269;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TLyxIxCGsbpT6wlF5owJdXeYciI7+R+6pGmeMDhvF3Y=;
        b=SkgsnCTTmI6p3Hht3pOzfAmFLvBA2u8DgQfYtIHlvIQ3UpGa2gsDT9rtgES3993M0n
         Gnk69rzg5D63zJtQpUSByT85WbkDujtJ+0Ni7fmzaRZaQyoQ9yC8M/+viHD7lWAI9bWp
         tmyUWk4Rg1UO5x38v75eF2bNnQGgRzdiXSqRfoMSjCdRtVsA7iQUAlv1gobtgHYM2H5Y
         /aS9ftQRHFbh8rEkDG4YFUpvcr84VAkT8F2RdIkt06MkqDbJ9Icgdy7zNXlHt9CK+rcX
         itc5nTCKhTmVCme6Hqk7SIKzAqW45O846nkKa68hPwq+Ne9oolLcyfUDk15HH8sUkbro
         LYcw==
X-Forwarded-Encrypted: i=1; AL+hErGsT6GPauA7l10N6Fd3SKAE/jvcwB9ro7l7zKnsLDmhV2ibYJ3FGnKDcbaryNbbo1uG1PB5L+OTk529TcWv/n5I@lists.infradead.org
X-Gm-Message-State: AB4q+uHhZrWNJpc3vQJEBbefeA6dfmQRcWb5wmitSmhjg46akTp0OuBh
	C22n3gr3mXAnhV0Nqku1E9a7WrONcVYBgETNuhVOSZ2cbiBquFRZikcwowlOxXqymqZs7eqwI9N
	Ej1b2+y0M5C0NocRERY24eolmMDso7c+M9QLsXvR/ZGFgFuiuOFfj07Bdl8YkLzcEc5g7/KlRIn
	4wtw==
X-Gm-Gg: AZFdTZfnUZlbv4eUPadW+D5jQD1C66KLsr489D7IOK6kWp51YgYcA4Skw84UtdgcN+C
	ePQ7zUoa25Z2RD+QgqZMIPLCVme04rVDvgvo1STBYJSES++NUbkJL5SXJAlyV1ZtoMEptSC6vkn
	Sml+pq+FSb02mLMd+IbNI5HER6sAAq+hWQlvAg3ID+TwSZ3G7XU3yXVHOlQBBpJauSu8atEYDWV
	FS8aAjfcG6lIZYu+BTEEyLoJbTu9y2lpX9xRPvXr7bDPgtqu4iyCtiVZUeqcIHVtVQnNV1gFK3t
	Kg4lNiR5Y1XfoDSNsrqJKiw1wnSjwDuouR2ZwC75ULY+FPKHtJtG5rZkcpOKvRvy3w5iaN4JaAj
	0A9/nvr++jYxJ08uii+rUfftLKls/vCKOX4ff4zFT2xGHMj/IgKyFVd7COUJhLlnEefJZzQm5vD
	N8fp10KmN0cdrHIiKipoYLEDpf6gJiijvwfMxSUzk8QmafME5zxlC0YQ0=
X-Received: by 2002:a05:690e:13cb:b0:682:8de:519c with SMTP id 956f58d0204a3-6820eba1a2bmr1670352d50.95.1798039469128;
        Wed, 23 Dec 2026 07:24:29 -0800 (PST)
X-Received: by 2002:a05:690e:13cb:b0:682:8de:519c with SMTP id 956f58d0204a3-6820eba1a2bmr1670334d50.95.1798039468449;
        Wed, 23 Dec 2026 07:24:28 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94a6e29sm5730009d50.8.2026.12.23.07.24.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:24:27 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Fabricio Akio <fabricioakio@gmail.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] iommu/arm-smmu: Fix interconnect hooks assigned to wrong impl struct
In-Reply-To: <20261223-b4-smmu-interconnect-fix-v1-1-af3def29c8c7@oss.qualcomm.com>
References: <20261223-b4-smmu-interconnect-fix-v1-1-af3def29c8c7@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 10:24:27 -0500
Message-ID: <179803946763.33873.17570688648482780350@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA1OSBTYWx0ZWRfXx8/djLLKVtIx
 exRnaOvBrGVYC3tpxEKmZzq3/T4lsKZTp+SCons86t/goTYrJQArZcyJbUsCmrEBhFPJNP0eLky
 Pwk4qk9zWdHLDcL/BTzKoypZSQmwLWnmhxy/TGtaYYlPvYTVL8uV0VYzsZoEdtFUdP7tVsbPZhF
 rPSHA8FTP6w+GZhFhaWarslN/lvoPqx7nrjsmFGNNRHPVg0ZSplCYLLQBdcsFDVNbZ80lRcfCaC
 eJIjYPHe/d1dGhsY7Z4E0cW6CEUV6BzfSDoJrzvLE28qbBNM5peqYYOXxiL7epoMge/oscqfLNO
 /LtJ94l4LOKeYn4lbLfzkqC1crg3dHjTzJ4hKX/wJFRWKCpMD3FQ0BXKsYhuZCpghNU7dFM2pcX
 /InhvfqiNEdvUZphePvQGjSYXIpGiFm5L7D5XjbZbVLTTzedmzho9MpqD0oO6NlYaZhbBdvrh/m
 VrHz/4J2RrjkP5jgwmg==
X-Proofpoint-ORIG-GUID: 2zI5m4RxalW2DW2KhgcDry2RzOkG8d6H
X-Proofpoint-GUID: 2zI5m4RxalW2DW2KhgcDry2RzOkG8d6H
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA1OSBTYWx0ZWRfX9SHDH0M4IX1p
 2yoiui+MBkuF36+E3d+Yju4MgoKaFygEfsWtlwPdK5ChduvciVj/McxS5iJNDqpprGjZS9AMBmy
 NmMZFndEBf7qaD/UcLGgROo0NL2cQ1A=
X-Authority-Analysis: v=2.4 cv=B9QsQ+tM c=1 sm=1 tr=0 ts=6b2be7ae cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=6jbKIeu7AAAA:8
 a=EUspDBNiAAAA:8 a=JDqJr-3GTbhpcMmxW48A:9 a=yHXA93iunegOHmWoMUFd:22
 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 bulkscore=0 adultscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1011
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230059
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_072431_093674_5FCEDE22 
X-CRM114-Status: GOOD (  10.18  )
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

On Wed, Dec 23, 2026 at 01:48:42PM +0530, Bibek Kumar Patro wrote:

[...]

> Move the hooks to the correct struct.

Tested the same change on the Eliza EVK and Arduino VENTUNO Q running
next-20261221 plus your v5 device tree patches for the two SoCs and a
lab device tree for EL2.

Without it, the GPU SMMU never votes in 20 runtime resumes:
https://lava.infra.foundries.io/scheduler/job/741784#L2025
https://lava.infra.foundries.io/scheduler/job/742029#L2225

With it, the vote is set in 20 of 20 and dropped on runtime suspend:
https://lava.infra.foundries.io/scheduler/job/741790#L2042
https://lava.infra.foundries.io/scheduler/job/742030#L2253

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com>

