Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B30606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 21:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=isJrz7du;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bQwTCMyi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AHjFhyBz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kQ1sofybZbUvxhMnYja+bH+tLNBCjt97nzZ/ApVOnl0=; b=isJrz7duZrmB8Crp3VCNg+IhJS
	vuQjIpxRW408gdIMhayi7HtfUdzqrSYaUmfWtx9iByNxFn7ZVhnKjo9FTHGOoLB9hh4r9NLdYUDF7
	aj/1SyInPqrmhhUyhBkUFKQNxNYztSrLUui93vtgdFaspTf5j/y69IxHkKM6VhFoGxBTAipHXJHLJ
	vH+rO4rgZGCK2gvk8LlKKyL3H37i69UBpmIknOslB+QqQQ8osPRw3zU3VRinQH2Kr8l401RLxNZbe
	cHXGyxqboBKQH9mSg0m8wElkvsWxjmomGce1vJ4SroDXBv9ADyzLrwjqJ/UZ8UkI7Wt3ag87IcdSe
	UfhiHWgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYryj-0000000CqKR-1aeH;
	Wed, 02 Dec 2026 21:35:05 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYryf-0000000CqJW-468L
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 21:35:03 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2LH388125182
	for <linux-arm-kernel@lists.infradead.org>; Wed, 2 Dec 2026 21:35:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=kQ1sofybZbUvxhMnYja+bH+t
	LNBCjt97nzZ/ApVOnl0=; b=bQwTCMyi0iauHMNaWS4sBm6XEVgYqL4hVGt07Hor
	olRTyzhgjvs94TDyQAhyHQ+MU9rd+ZR14dHler2VUgdzYDS9pn+B62wLCUUqo8cq
	oO5u3HT8lr0+bSnZ2oo9ivz+Rr5NXd7bN9X433af6lbupoZRNIdy31gGeD8Qpqv2
	q6mjifuut2h3h1A7AhKQ0PJX3fqZ3DOdhSjAQZa73wHSrb+Ky6EGwwEb2LL6tv9q
	AA76ONurde0pWrr1JxuJPuQY9j7Gdo0wxTijs7Y9Rd1luiSvKlhh/UN0wGHPLv8S
	HudOeTRCjp/yE+I0G/6xUSo7+C+9ewugPL+TlfTphujtLg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jam9ehvne-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 21:35:01 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b59be340dbso4982581c88.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 13:35:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796247301; x=1796852101; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kQ1sofybZbUvxhMnYja+bH+tLNBCjt97nzZ/ApVOnl0=;
        b=AHjFhyBzjQ8hklnigPQHFfbUNczP/0Z9sparw7aCCehDlqoVKrjVo6V+2A7sC8cDjH
         S1xq/GU4V6CvVaUbGqL182yeRlm0eLE93oFwIcjsaTDo61S2Y8uC4Ih/wyw01Vwxr+XF
         mQD12WKqEZKjkwlWCUdH+kSzJUK4PW/QdCXaRgSOks+17XU43ypDOpqnj62kfcJ5OvaD
         8n+AX4J3VPPOTX3YUjAj9zC4W2uu20r4fl95n/bJu4EnZc6PYe1QSyKCM8U4JNzguifc
         YjI+i5D/xUwSKetoNMM3Pk2VYUjBOx9/LYDVxh8Y0S6p9ytSPNoeRULOTlLnVcw7jOBV
         CeQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247301; x=1796852101;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kQ1sofybZbUvxhMnYja+bH+tLNBCjt97nzZ/ApVOnl0=;
        b=DNAFf4FUldKJRfp6703Me1y0eP+jgdSZEukBKWwWSDOCsaTjeX6y060OZoJgoQ4sd3
         pEcZeAKioW2my6aL/hLv99W52ix3Jw6rTqyrBBC9FpRLaKBkpCfYa7XE4VGa5DvgmFLS
         6LrKzWiim9ocXKX8NfSnpkuW6Y5QUYBjwL60U6nHFq9Tur68DTo7F34ruG13aRqe+cNT
         LIxxq+3mfz9xkbRW3j5PzjWrgwj+BQmDdpdx0HhmzolHs5BmpLhUkTXb6WG6zmZVwPqd
         L43lVCfrfmKlejH5PuS5M92/zmtDTwEisfqKytD6thtaf9whE3JDnvrTySjSqTdOrYTA
         A1GQ==
X-Gm-Message-State: APuU4Z8xxx4Dkmndy3/JHQNlB08bJ1brWLTiBVqyOrQkv+oGTg+sscdq
	/8RY7ZVKPpht+EBMEqh7rHnu3BjfPa3Mz1fa5wzgr1sRMtnTxyJ+RenQI37faPfldZViu3UWJJ3
	3DX1QK8xzfxzzgWja5ONC7uEDgq4t223myG5EbEm4/yCjjlKB6gDsGnyaYf+San6qy5rriEBP4f
	qWpQ==
X-Gm-Gg: AZFdTZfhiWvkv2jUtYdrZaPqV8yOlglhfWTSu162EA9tBcfDQG64YpYdUtNSAKQb9WK
	Uf3GX6nNlU04E450mu3z1XO3dZdm2leCtdT/z72tMPwRl2jIuEQRU/CT+s8iGua/MbbjtGrqige
	unGudCtaYqvrAC9d5KW2r1OetpeGkoQW37OvoR7q62mYJoW29ZR72uHvwxTmzrOSNjDLE2bRcp7
	WaXglnpuxzuDOkNdfSHg0VnyNhwllc7L02ANauaI3mAKjnKQrRa9z+al1+vibaWfbwqaGl+mYvm
	BgsEA3EtzdDnnbgE62gjesEaG0lPPfLgQNC6tnEgGS08TmaoroIUtay03d1nYwLnGwwbB/Rwqvy
	JTb4flEj3YylPnTQMyoQ03Vq7HjNr7ioZ/Tu2snZNIEmqpU2Y7E7xKB/ycaST1CpXzghSrO9JDw
	n2DFLZisWHJ+K7ngp9q5Vz
X-Received: by 2002:a05:7022:3c07:b0:1b5:514:6a23 with SMTP id a92af1059eb24-1b55689e9b5mr34394596c88.13.1796247300610;
        Wed, 02 Dec 2026 13:35:00 -0800 (PST)
X-Received: by 2002:a05:7022:3c07:b0:1b5:514:6a23 with SMTP id a92af1059eb24-1b55689e9b5mr34394565c88.13.1796247300012;
        Wed, 02 Dec 2026 13:35:00 -0800 (PST)
Received: from hu-ashoraj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c1142sm92730244c88.2.2026.12.02.13.34.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:34:59 -0800 (PST)
Date: Wed, 2 Dec 2026 13:34:57 -0800
From: Ashok Raj <ashok.raj@oss.qualcomm.com>
To: Vladimir Murzin <vladimir.murzin@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, catalin.marinas@arm.com,
        will@kernel.org, mark.rutland@arm.com, lpieralisi@kernel.org,
        ruanjinjie@huawei.com, liaochang1@huawei.com, maz@kernel.org,
        kas@kernel.org, Ashok Raj <ashok.raj@oss.qualcomm.com>
Subject: Re: [PATCH v3 21/44] efi/runtime-wrappers: Permit architectures to
 override IRQ flags checks
Message-ID: <axCPAZm1kxz0nuOj@hu-ashoraj-lv.qualcomm.com>
References: <20261130155506.118408-1-vladimir.murzin@arm.com>
 <20261130155506.118408-22-vladimir.murzin@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261130155506.118408-22-vladimir.murzin@arm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4NSBTYWx0ZWRfX2l5ENYGUgoGC
 5KZG0/wDxJq+wjmAePAc6XCPidnXZbkn9tMnZ5B44NsvjOuFEEM9EYx/EJAeNiXHK6dNRN5kn4i
 RsecVSn9lB7l0FQnhRYUSOap5OVJRY4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4NSBTYWx0ZWRfX44thwxNT1rpj
 G7slLdfzeqMz+zgAXMqoClAxBx225zGkxMumNGFWt6YWiVdtM2AcAt51BecrSeKALDoma/lWNdo
 3JtQ9GCAcV+oudBb59y6J2ns8U+dhHDNrzQ6oFYN1FiFwSRtyIpHPS33dSaZBixFSWK95K/Go6O
 cEqGiqMLCieMTCDD7UlnEyQrT6qAxqPkT0j33ltrmThlscgJSwk6yZk/VxHzvFQyLpE6NP19Clz
 wfRbWlAVSO/p6LZ55FX847+MK9qhXBE+jf4R4GOega+6fEE2V239DBVh+eEwcJUZOwkoe06rGJa
 LOktS7frKjhIkyx2PmpIWJcHPy6mzoB8584gaDs72Pucy6qXKW2efHwFGUoDfIzLYzfX7oHXwb2
 A9HlfgMVWfzCaJ7Tyuoz4vqvHfKaECQtiJf82OzFq+bY5OIC3Ebu3KC1dYIfCDbuV2KENKZJDLX
 rYubV+cqUAewQRBrQdA==
X-Proofpoint-GUID: JyZ_7xnIWqM0lXFECKQDcUYuUqdkvWMH
X-Proofpoint-ORIG-GUID: JyZ_7xnIWqM0lXFECKQDcUYuUqdkvWMH
X-Authority-Analysis: v=2.4 cv=NZdzRGD4 c=1 sm=1 tr=0 ts=6b108f05 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=o50y0SryKtbvRQfRdCYA:9 a=QEXdDO2ut3YA:10 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 impostorscore=0 clxscore=1015 spamscore=0 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020085
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_133502_025056_3E46CE2D 
X-CRM114-Status: GOOD (  14.24  )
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

On Mon, Nov 30, 2026 at 03:54:43PM +0000, Vladimir Murzin wrote:
> diff --git a/drivers/firmware/efi/runtime-wrappers.c b/drivers/firmware/efi/runtime-wrappers.c
> index 20d63d028922..4b633132f707 100644
> --- a/drivers/firmware/efi/runtime-wrappers.c
> +++ b/drivers/firmware/efi/runtime-wrappers.c
> @@ -151,6 +151,28 @@ static bool efi_rts_abandoned;
>  #define arch_efi_restore_flags(state_flags)	local_irq_restore(state_flags)
>  #endif
>  
> +#ifndef arch_efi_check_flags
> +#define arch_efi_check_flags(state_flags, caller) 							\
> +do {													\
> +	unsigned long cur_flags, mismatch;								\
> +													\
> +	cur_flags = efi_call_virt_save_flags();								\
> +													\
> +	mismatch = (flags ^ cur_flags) & ARCH_EFI_IRQ_FLAGS_MASK;					\

Should the above use state_flags instead of flags?

