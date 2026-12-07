Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA52606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 17:52:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qdStXkk0;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SYdw6kkk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bH2W95Jq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lQ3F6g5i1bynjPGho4IeNBbSR4t9WibV5H8PdIj/J4E=; b=qdStXkk0bsyF1Jy4pG5QmncX2y
	Bw7mhwncfYTZ5xTbp3b3VI+x8tOfhU6HjjCmHQGOVaBFnHTlgERse9bK1qGklsCiJ8YVR8J2PPRmZ
	ha7+Lt5/M06/CMvkkUTaVu6mAseJSHP+/rZa/KExkcEObkKmd1yVh/aFL55DfAFJii0Za6y47gE69
	9IgHvOIRzzZUpAO9OoESlRhvQf2C8pb7GOKgFgOFBndCUaESPLJ1I0/o9rVehR2jQMZs3/new0l0Y
	Sv0MMhLk6KuQ5H5AqFew99YWhpmz4yICGa9ADagXMjfAg9W4g3VZ9X6vabkaaclRzUj3TJGORKt12
	ZzkCmH6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacsk-00000006m5f-2tHc;
	Mon, 07 Dec 2026 17:52:10 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacse-00000006m3r-2GuM
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 17:52:10 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GV3u4405659
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 17:52:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lQ3F6g5i1bynjPGho4IeNBbSR4t9WibV5H8PdIj/J4E=; b=SYdw6kkkp7su2cDE
	mLHQguGwodro2VAaJGusm1mqZui9i7sUQkzXw4r1BdpfRUlD3JZUVGIWGrXWRz+F
	iK5wSYiIYPNTyGjJyFYpuNcpwEE+sI8/gw79uhuiSXfO/yO4GhOHot0u7h/3qZ76
	pK4apZ3vUh3f4bTp7/O5I0UIXyaP170qhFi6WA9YEnqM9NkR3g+HWAt8EHpQ7/j/
	CgdRJLsEDQId6qi/D4vNTew7D72cn2QU8zFlp3TCdxpKWkoJ0ZEitil4y/C9TvGL
	tKM42tDiHyjA2fd8LyAyeJt2M48Bq5oiZQKappslTtgx874SSadOtCiM6oJkXC2h
	j6ggow==
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduew9t0v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 17:52:03 +0000 (GMT)
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-86320da67fdso5206280a34.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 09:52:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796665923; x=1797270723; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lQ3F6g5i1bynjPGho4IeNBbSR4t9WibV5H8PdIj/J4E=;
        b=bH2W95JqZhsSuFeLwRJxrpZ6glL/JQdueqObB6fKbqr9I7w29iv2IRgvO/sCW6DjW6
         9SoIF8m8pFMANXISrZD5vfKVq3UjfXd9il2c9dTO4zTpcCf1elMWx9XJA2/K2sKnbNBh
         BfTgevUv3/yr/jmRz4x1D8TEB69wBnQpXga4nqcLq2cBSQKt0Hh+SBOM16HeiQ697q2X
         GO1X08QjESsrgjnfqRd9mRKyqaQe9tBRPHseol0EpT9Je347x10h1S91HmWFgocXMFR5
         z6zos1e3+F7tMcAq11P1ynhMMTwe12tQvwJZj3x/TrIaj8HK1OT9TTj7rxFGLe8dfeiy
         N9+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665923; x=1797270723;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lQ3F6g5i1bynjPGho4IeNBbSR4t9WibV5H8PdIj/J4E=;
        b=DI1ige+x+KLFkoLk3zhNXY6z77DpBLx0FVuZVNUHcU29RR7yLg6i55zl3qNYQFmEok
         M5PtYglue2p3ZlTb4R7P/ZC4g4DbbZA1ZO7GOmpVmGtWCSkPWuZKANJuMkUQ/DQXp8PI
         iXeuLo4eB+FLChoDhJSbxddALdLXsgFEJiry9fN3i5oYmMC0Zvz7TZlQvrfTV/UeNgJc
         uKil3u4SgJc6QexE8JTqGcwRmLi3jnUEGv91Ah64k6QVHs157lWyxPU4NKdHPnWiD5d5
         k9xdcaPz31K+XmjXduHsZVMcgezAcPnTX0YGheP9hVhweIxGW0g3UDl6sJy2Aoj+pr9+
         jKvA==
X-Forwarded-Encrypted: i=1; AL+hErFsdaLXOLCERzPotOuB/Hg/l/HVP/sEDhe+I1Gmn8t2GpWVJbSlcPOTIJ8UG3/JF7Z+bQVgY0jZh0IhrKknEsLr@lists.infradead.org
X-Gm-Message-State: APuU4Z8/tvTY1LrlP1qUsP5a+6oqfN+yLuAlGhT0jnEZwEFK3C8bC1Kt
	ba6A53Gn3p+WhgUTDPjmIJOTN12A3iZZx5lVj0nn5OosKVdsGvS8pTlU2J4sRIn+A0cyxp4zez3
	jSGbLt/op6vOmWWYd52CPuf/AEQWvb6KYgkhHwQxrkTUboFmr4MlE2ndOxdwKjXQxBEBnw2UqPc
	muog==
X-Gm-Gg: AZFdTZfaBF+LwQEwm2pCR0QSGi3CgTj2N3Ss7zldkGppqCEBKAec/Vk9Ow3ejLyN1Il
	8Bj5Vj4GPsadPyEigz2+CgC5cLSoufljMzwYbX4OtqexO41LnADUJYhMaiLakVvXWfIgVxHk6Nx
	UfSwCE9bANMj1AWTFOaO4RtiaervVtGN8CenVkdY2nyAMmZpqEizrK+DmmLXeaz7ELeWuTWgDTl
	zgof7Miswat9e9anSOAkYRWoJc8jQxQ16wKdy2blv4s5uYT7b7Tvs15Gg6FqxfU+kRxfANdEymX
	LVG1YsH5hxNQPGoyPbTFch0N/2RzFJfx1/VlN1P7VVT4AeCxTtZM61+AqU1d9i9U1wSzN5TuKpI
	ocuDQT4rXZvv0AhAutlMOLVnuh2jSFqPew54KvAQV5haHdVPL7saFsHgQAxuiId2eAA2j1OVwR7
	ZMrF/rFHE6F+DvjFw30a0F
X-Received: by 2002:a05:6820:c2cf:10b0:71a:ea6a:4f64 with SMTP id 006d021491bc7-71bf206feb0mr6296765eaf.50.1796665922945;
        Mon, 07 Dec 2026 09:52:02 -0800 (PST)
X-Received: by 2002:a05:6820:c2cf:10b0:71a:ea6a:4f64 with SMTP id 006d021491bc7-71bf206feb0mr6296749eaf.50.1796665922569;
        Mon, 07 Dec 2026 09:52:02 -0800 (PST)
Received: from hu-ashoraj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef137524sm10627212eaf.11.2026.12.07.09.52.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:52:01 -0800 (PST)
Date: Mon, 7 Dec 2026 09:51:58 -0800
From: Ashok Raj <ashok.raj@oss.qualcomm.com>
To: Vladimir Murzin <vladimir.murzin@arm.com>
Cc: Jinjie Ruan <ruanjinjie@huawei.com>, linux-arm-kernel@lists.infradead.org,
        catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
        lpieralisi@kernel.org, liaochang1@huawei.com, maz@kernel.org,
        kas@kernel.org, Ashok Raj <ashok.raj@oss.qualcomm.com>
Subject: Re: [PATCH v3 06/44] arm64: smp: Prefer hardware NMI over SDEI NMI
Message-ID: <axbyPmJcQVsBsXJ1@hu-ashoraj-lv.qualcomm.com>
References: <20261130155506.118408-1-vladimir.murzin@arm.com>
 <20261130155506.118408-7-vladimir.murzin@arm.com>
 <98742f45-9079-402d-8e22-51639b8af7ec@huawei.com>
 <d62b1534-9c06-4b8b-a08e-090a3a9ad155@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <d62b1534-9c06-4b8b-a08e-090a3a9ad155@arm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX/VppEjQvFsGA
 p+bP7eJ4O88H8CHr4q4LjAXfSi81rX1SLC4spZJkzTG8gP2IkuWo0+NwrS7graNF0dPp3UHFpCA
 KTpqrcsGEi+F8mi0tddQS+2+gHPrpl+NbAUPfaDfJg8CKWr7Lx5kP5etc6wmydqOpwVvvqCzCTK
 ROZooraeW7HCKCyGOASHDBOFrdxe8R8ZRtfSpNGZro67NnfqKMcd0OFsB5tljAfNXUgNsk0ZABu
 0h2EzrqlPNKj/1bed6Hognl75xyv/DMXSLgwyWTgLWEa1asgqqq8SP79RfUIy9cjfjQF2AxKdOf
 d/6NGdyK2BuNvM/jb9sar4V4RgizgaU/CiM/iE6627FkPcmff0xKgnC9prxfLHfmVFuz3QXuRHz
 QFFZFhKC184CKscR2FI4YTZo3oBHXNy45JGIFixc6kIWUNJCGXH7j/V4JvuTVL1SpyKSHUjh1D2
 4uJijRA+VfECxZCrwkA==
X-Proofpoint-ORIG-GUID: AM8KUHqHL3kIHAcfB0ej_GoYGm8cCCcw
X-Proofpoint-GUID: AM8KUHqHL3kIHAcfB0ej_GoYGm8cCCcw
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b16f243 cx=c_pps
 a=z9lCQkyTxNhZyzAvolXo/A==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=Khi_GvzC051YEnxfbn8A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=EyFUmsFV_t8cxB2kMr4A:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX91V776n7i7PN
 bQJGfL/LmFNz5WPiriKm2alRQR6rcQx45XcWHtUAZ9Tk7pF8QvreukKqZi2YDh0ebbRpSLbjUo+
 cDadPh0Iw2u8xfHCqCtMzYTL7a8sgL0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_095205_005185_29E442FB 
X-CRM114-Status: GOOD (  24.66  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 01:56:56PM +0000, Vladimir Murzin wrote:
> On 12/2/26 06:11, Jinjie Ruan wrote:
> > 
> > 在 2026/11/30 23:54, Vladimir Murzin 写道:
> >> SDEI NMI is expected to be used when hardware-based NMI is either
> >> unavailable or disabled. However, when both are available,
> >> arch_trigger_cpumask_backtrace() still prefers SDEI NMI.
> >>
> >> Historically, we could not guarantee that an IPI was backed by a
> >> hardware NMI, as the interrupt controller could lack NMI support or
> >> refuse to configure the IPI as an NMI.
> >>
> >> Now that we can check whether an IPI is backed by a hardware NMI,
> >> prefer it over SDEI NMI in arch_trigger_cpumask_backtrace().
> >>
> >> Signed-off-by: Vladimir Murzin <vladimir.murzin@arm.com>
> >> ---
> >>  arch/arm64/kernel/smp.c | 19 +++++++++++++++++--
> >>  1 file changed, 17 insertions(+), 2 deletions(-)
> >>
> >> diff --git a/arch/arm64/kernel/smp.c b/arch/arm64/kernel/smp.c
> >> index 7d4a31ee9a4c..9e5b4bcc6316 100644
> >> --- a/arch/arm64/kernel/smp.c
> >> +++ b/arch/arm64/kernel/smp.c
> >> @@ -955,14 +955,29 @@ static void arm64_backtrace_ipi(cpumask_t *mask)
> >>  	arm64_send_ipi(mask, IPI_CPU_BACKTRACE);
> >>  }
> >>  
> >> +static bool arm64_nmi_trigger_cpumask_backtrace(const cpumask_t *mask, int exclude_cpu)
> >> +{
> >> +	if (!ipi_is_nmi(raw_smp_processor_id(), IPI_CPU_BACKTRACE))
> >> +		return false;
> > If ipi_is_nmi is true, it can be either a FEAT_NMI or a pseudo NMI,
> > does what you call hardware NMI include pseudo-NMI?
> 
> Yes. By "hardware NMI" I mean anything that can make request_nmi()
> succeed, which includes both FEAT_NMI and pseudo-NMI.
> 
> IIUC, SDEI NMI is intended for systems where hardware NMI is
> unavailable or disabled. If request_nmi() succeeds, for example
> because pseudo-NMI is enabled, we prefer that path.
> 
I read it maybe differently. 

Why can't SDEI_NMI superseed pesudo-NMI when present and enaabled? 
in order of priority to pick preferred NMI path.

FEAT_NMI > SDEI_NMI > pseudo-NMI?


-- 
/ashok.raj
ashok.raj@oss.qualcomm.com
Qualcomm Inc

