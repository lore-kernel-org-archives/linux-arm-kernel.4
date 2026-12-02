Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A8C606A681
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 21:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=exgNj1iW;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YQcKsiNK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AkmfejAu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Eishyp7dVl0GirC3z6ghfrrKFeETFjrxRErLlBhAMvc=; b=exgNj1iW3xML7gnL4RUzZiXhOi
	+wOcZb0kYRcDH+pPTYmD45BhiSVSkkjgjUXnS/kA+Gjb1KaIeAlFSCJG/spG1iOQAdKXoo675iZoz
	h1lALCS7MeEZPsZyAyvkjR5f1Ys96lSi2oq7Lx7kMnmGMAKZ3au2jr4pZq4iF51pGWV32msJgQMvq
	9a99sUMCAvSsEGhu5PVbg9SRtae9ojFznIsdH4w+H+8BhSct5W8M1Hv37ZwnmayTIhG7lozKVfZ82
	iEbMQti6ML29CLDKPMX8IAtnOPvA8LmmkdheW9+n+P+v7iq1Zusri85gy7+3pE201TfshmizKKcVj
	us4SA4lA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYs1s-0000000CqfP-3Rnp;
	Wed, 02 Dec 2026 21:38:20 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYs1p-0000000Cqea-48P0
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 21:38:19 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2LH38U125182
	for <linux-arm-kernel@lists.infradead.org>; Wed, 2 Dec 2026 21:38:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Eishyp7dVl0GirC3z6ghfrrK
	FeETFjrxRErLlBhAMvc=; b=YQcKsiNKb2oV2eOyvns1FfWZQ4vnUZnUlWMLYEhg
	JWakyRkTwr0Hhg6DsmPvQ4PQbarUv44JowzrWo5X71PJHpVabbUTAQckLv+JXHa0
	8BUJt+O5170ZY1tAcNN2XQCPwO14st1vGhxLun3qok93U3+ChmcRViNEMuMBNDp4
	g42+SMicfGrYAS+jZ3TLVrSYR+jOtj2CcD8+xgkCc/ACW6BtQo4OrHxqXI+UCJZ5
	uGinCsQGiKDuhueohmljIgxjhPOHdfKcQuvni4cKJ2Kt4SWdp7kzRYcLTMufRukH
	ATMWb76XhCgjsJWPzi+ygj9kmIGvuSAxiRysgQzvHvf3JA==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jam9ehw0r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 21:38:17 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b59be340dbso4987760c88.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 13:38:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796247497; x=1796852297; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Eishyp7dVl0GirC3z6ghfrrKFeETFjrxRErLlBhAMvc=;
        b=AkmfejAuSA2jgs7WIe9Cq2wx8yfEIPSUfgM500ChLUyCo2p55jLFuICUO5hWsRWGaa
         fFsXKsDsPzfovOMU1HNecaR+ckEWJMhR/+QfwaQSjh1Qp3J4vCbrvSjKeaY/Fq0atut0
         xKbz3bpzxyUdq9h355CzTucl5RU2UIihTdhPmiSFXz98xUPmX3KcgEX75KfZpOR2rob9
         HTPD2JT9tv4YgkdscNmTnvo4IiIzUUXskWr/Wgv7Cx/NBTLR3aLkG5XkJx66fX20Dz8E
         myg1FXp7E/0GOmJOyX5RrQ/CVaqxcLaKukHOANkxYkwZdUnN+VG7X+Pz/UkmsAj1ZNgE
         CD/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247497; x=1796852297;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Eishyp7dVl0GirC3z6ghfrrKFeETFjrxRErLlBhAMvc=;
        b=gG5wx5tQu52XVGqsovSubi69xaZ6QTqtHznhcMNMmWQ8dF+ymnWsZ8pP+BMLmhZXRU
         3xz3qEPVqhpi0QzCYB/ZBzGNGBC8j90MD5JjTcQL6grXPFHQs2YPPASBf4d8gwyQgQ7U
         p56VUqzuvdi6XeOwZlfLH6F0Ag+pludL5Cp1jK0ziafHCidrpe2undtgV5Cce/wD1tnX
         oyW57RsWpfAewYJoQTAp5J1kSl6XDbiULSGLowRBXSmDTMyg5aX6ZA+bzA2toJ1AVF/d
         SEuowoNRRQKaz0tPFin9gmCrll8TSBDKu5JikWKzPnV3rvkr7z7fOx3zNH1/5NiaITsV
         85OQ==
X-Gm-Message-State: APuU4Z9Ytg3O5rNuqQd6af8b+V0XHnVFJuKjZPrZwaIkcaHY1MHi6LK3
	cRxw5pCsBNzB2A7UGcuDqAu4cKYaUJGJk5zbDO7KlmicWAR7BIe2ZDxxk/dYSHc5q8qBVzHoaIG
	ie2WIniH2xljJW9jfJYJbZHyqWa24xd2Xa+vxhHBA0eVSYYJ7y8Cw7E5n0p7je/77si4Xie/9Yt
	svDv0kHmw57g==
X-Gm-Gg: AZFdTZdPF/XYg7S0cObuNUwTIkWhJr3+apb86dLrH3QQiKZetzrUvW31BRgXPW3PlJ0
	QUP/xT968hHkGauNNpbx5cmJGMdJhM3u3Xj1PAeTtOFcKV5V6llUWjdGsGbt1noWFz4In2tTkmY
	UNEiW0xjlqZsOfrdlYrRfjfQiLndjHHzRh2DLLzMnPkPICWbYZPKE2rsq4vfn5KBTZfEOsq6ff5
	rcHjfKNzikfpyg41NFwKi8jCqiJXWK+ZEsxYQ8mdouNotv2n7otqb2qF8lLefy+INFu1D2ywhoN
	XusXFlrlhyC6KgeDlMgOfvMT7bAnvn0GYULbOmiWMrQevrEo8zsniPJdL6WXm4JpULvumbUBipE
	8m9uS0NGMs/LrYUYw7NwIq6ifJ777GLSx52q1XzdSpyssWT1cn9Mk5J5GvDH1VdtkvyrRMnKWeb
	AsXlxlYV2QQAuMLoO8XTfr8w==
X-Received: by 2002:a05:701b:4502:20b0:152:9e88:daaa with SMTP id a92af1059eb24-1b55690040amr40222302c88.36.1796247496383;
        Wed, 02 Dec 2026 13:38:16 -0800 (PST)
X-Received: by 2002:a05:701b:4502:20b0:152:9e88:daaa with SMTP id a92af1059eb24-1b55690040amr40222269c88.36.1796247495665;
        Wed, 02 Dec 2026 13:38:15 -0800 (PST)
Received: from hu-ashoraj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5568592adsm92494269c88.15.2026.12.02.13.38.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:38:15 -0800 (PST)
Date: Wed, 2 Dec 2026 13:38:13 -0800
From: Ashok Raj <ashok.raj@oss.qualcomm.com>
To: Vladimir Murzin <vladimir.murzin@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, catalin.marinas@arm.com,
        will@kernel.org, mark.rutland@arm.com, lpieralisi@kernel.org,
        ruanjinjie@huawei.com, liaochang1@huawei.com, maz@kernel.org,
        kas@kernel.org, Ashok Raj <ashok.raj@oss.qualcomm.com>
Subject: Re: [PATCH v3 29/44] arm64: nmi: Manage masking for superpriority
 interrupts
Message-ID: <axCPxaId5F1OgFvH@hu-ashoraj-lv.qualcomm.com>
References: <20261130155506.118408-1-vladimir.murzin@arm.com>
 <20261130155506.118408-30-vladimir.murzin@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261130155506.118408-30-vladimir.murzin@arm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4NiBTYWx0ZWRfX4cbmIEE1cH3P
 JLOOvI1jwaFiK8mEElrn6O+PBSZbm4fKaC7BTmf3LQuGz09BqDv33EV+6Z5z9iQMO7mnDfYxSFK
 yKsBGcZYZ6Qt44CEyNV+2Dwfls3dIU8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4NiBTYWx0ZWRfXz2yriwK3oTfu
 0HnfvtJs2P3T8AdOBbHTPz+D5jolkuU4TzNLbmlsRuxfMGx0FllkId4ezUoMmOawJPyM/vUxtwo
 5rwENm0QR7px4ITCaA6uy68Fdhw5Q7XHESkY7fHiMGlFH+i3Ym7mE7PXXQyOBaVJLS/qPn8aki3
 UQ5nH//om2bDJ7SjhLeuV6EDvnBgCUlXwEPU7DbscAkvppO1uPcGgA4Gc8hwO0dSoakUgBft5bL
 UZ4NcRA8Rp1NszxqCqM1+9LawdbIJkod+P83pGX0/NQbcNHPKUBHJdjySoPeu1HHktWbytYiQsu
 VikqQ4t09Mn3o6cl897tKNDSrNZIcgq+2CLo3LzIJZu2PFQJMiMsNCi52kXTqb4Ru6YUECd+LAC
 0Rq7Z0h/7uzYPxjQ7oyjbOu8plwMogz/cVLvlxAYXbsky3gPQSGumEN5M2U0IPDljSGb+EJf4p5
 xHbPJSMtbsr68lcieow==
X-Proofpoint-GUID: xiCAeWAIxtD45HUD3LG5LM8BdJXJVBNT
X-Proofpoint-ORIG-GUID: xiCAeWAIxtD45HUD3LG5LM8BdJXJVBNT
X-Authority-Analysis: v=2.4 cv=NZdzRGD4 c=1 sm=1 tr=0 ts=6b108fc9 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=BUHKrngPdf8f79ZrohcA:9 a=QEXdDO2ut3YA:10 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 impostorscore=0 clxscore=1015 spamscore=0 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020086
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_133818_590126_D2DE1C96 
X-CRM114-Status: GOOD (  13.69  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> diff --git a/arch/arm64/include/asm/interrupts/common_flags.h b/arch/arm64/include/asm/interrupts/common_flags.h
> index a4e53c51dfe8..1055cfc8a2c4 100644
> --- a/arch/arm64/include/asm/interrupts/common_flags.h
> +++ b/arch/arm64/include/asm/interrupts/common_flags.h
> @@ -20,6 +20,14 @@
>  /*
>   * Exception context mapping
>   *
> + * FEAT_NMI
> + *
> + * CRITICAL -> DAIF + AllInt (corresponds to the state on exception entry)
> + * ERROR    ->  AIF + AllInt
> + * NONMI    ->   IF + AllInt
> + * NOIRQ    ->   IF
> + * PROCESS  ->    0
> + *
>   * pseudo-NMI
>   *
>   * CRITICAL -> DAIF + IRQON  (corresponds to the state on exception entry)
> @@ -84,6 +92,9 @@ arm64_exc_hwstate_t __arm64_exc_hwstate_of_nonmi_context(void)
>  	if (system_uses_irq_prio_masking())
>  		return (arm64_exc_hwstate_t){.daif=DAIF_PROCCTX_NOIRQ, .pmr=GIC_PRIO_IRQON};
>  
> +	if (system_uses_nmi())
> +               return (arm64_exc_hwstate_t){.daif=DAIF_PROCCTX_NOIRQ, .allint=ALLINT_ALLINT};
> +

nit: Maybe use tabs vs whitespace like the rest of the code?


