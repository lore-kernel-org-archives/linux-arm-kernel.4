Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C45F4606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 18:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GnZXter6;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gLz4atTb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a9EKyPeT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hkuYToikHGz2JJNqUxRfYkyK1WPPTZKdsiir7c1MdY8=; b=GnZXter6LC9WkW
	yf7SIR62kh+tTYhhUvDBN1uAwqQ4vjOnmvvZn4a1S/JgrDWonBE4He1rthleRrs+yXZMXBRcTxsrl
	/KMX0OlL8sYkfMiTP7ZtN8FD+mBzJPsLBUxh2jICTfo0H49gELdsGf0GzwZWjzGe+Z6qp0l7qdIUv
	i516GPoiedeWB6RB0deZC4P691YSf4mxEO2ysEQ9M9tud6l9SEr0prulZQfD6LipXXhPdPF7DdeU0
	V0Y78qJQF3uEC1FTRhZ/JVar26NpULdF8IXE8Qgi/yO0m1eQieHu3Qorygm2j9t04FQ+lmRBOLW/2
	5b+L2u/5lYKGZRx7ifxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiyk-0000000GJXh-32tZ;
	Thu, 10 Dec 2026 18:34:54 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiyi-0000000GJWm-0vYj
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 18:34:53 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADs3Os1715621
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:34:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hkuYToikHGz2JJNqUxRfYkyK1WPPTZKdsiir7c1MdY8=; b=gLz4atTbrZQafqU7
	PZZsEGYNRq+d0JdX54tZjJNtdWu5OrRvY34HS7f3D87ftb2Lin3lLy9s84fSrNFI
	N5WKO4hkdhClvbWs/ang4Sjolq1TP4B7JuySspYRe4e/rw3ypJtbBQqnYrdp8XEX
	jryZkeB9cPHwn0raVGiY/Rov9jatiTBFfebIBsrkyYRv2+dOCAiYVhWuA8yGRxLX
	UQlVuxjzfbBmWRLKeK6W/oI15VY03lgXPcwCWKjuEWKalyQpGDvwpwtFLAxWcXxv
	C2kRm125RjXHqWr9NEzOuWMUdWnD+4NUww3USeQVSOKggknd0TYMrVDsHJdvgEU3
	WNlB3A==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwcd9k8m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:34:50 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-139b62317d0so578061c88.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 10:34:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796927690; x=1797532490; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hkuYToikHGz2JJNqUxRfYkyK1WPPTZKdsiir7c1MdY8=;
        b=a9EKyPeTVFC5LABLxAidibnNMIustmhteTXR6Wi2SIGNUHM3YaBnrEmpX57gaNrqIG
         /eUomEjuVPS1gYT4QNlxjZjxoRvespeFHPoi7rSsRir2v3RVUY97HoPkRvHpShB2tJ5h
         id52UZZKRwYlaNB76weQdeOBJzT1aghIyu8yjYlFRcBVLZGleWb18PWYvFfafK/V3QwP
         ZgdLN6Sj1UK1H95CtTFcT2F6v8p/1SONKOjxRLzD+irLEqfbjmteCDhpM00gc2M6mDqT
         LnhLrj0htPCpQpF4hMojvrd3BYP/OxCTd0IZsTYK7SqjvQXh1FapAv6Da42xHq/AC7Nj
         vbSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927690; x=1797532490;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hkuYToikHGz2JJNqUxRfYkyK1WPPTZKdsiir7c1MdY8=;
        b=nAvT0g6RhhXBFQ0TDYGwi4HC3U7NVpzj0jyuWdnl5uHzAFfcWLalo7IWmBZ4WD7oSY
         8FS6jX7PF8M9jLrPL9DYuqHWirTqNHEzrbnR95RiqBsbo9tcjdrPPymmbSYG+Va3JIl6
         rr/Wsm0gL5gUgPpffM0ld38uzXyO3HqaidL0mq5WKKZ6M0DxtyJaSOri+6UvaFq5YVwK
         4R5VORZmhXRDA8cEsptS6vuAzvKg9bJc6rCeVZ3MXMXNZAigaJ3Md2wmUNDkgAQLNnyF
         +O0hWhs7EXrVH/0BX/ySX7sN/fACIEictH1I5NNVs+LgI9LcipVoT9W5e1krqEE14nEk
         yFsQ==
X-Forwarded-Encrypted: i=1; AL+hErHgGVkPb5WD9GuuOH6Q7r9aQl9xJuj9RA4+0vWqZAOhh7sU3PCUQExKdoxZlmydFkx6Lg+Ty1vXotwtShz/9+oz@lists.infradead.org
X-Gm-Message-State: APuU4Z8FrBorhckWmoJPwKX6gd1VGByCnPZAZYEb9jt9m3JsvwdsBmLk
	BhLNsJHMp+Pk9XNPoY5THWIFIZHJKCLUOysLUbUU4nb8ona4kGG2PZTOGLfQkCOmmIWjgIx6RGB
	gjHC9vWZxozXTtFCkQTQhuuLeQYAM/rKQ5IIJxbQ9HFA1s2wSg+D4fR5raDU0Eu9zeh27gvNwfg
	VGKA==
X-Gm-Gg: AZFdTZcWEM2wMmU5AZF2NcIrDKWVXfFBpRRtJVaAtSa7Dt0QbUpr+VF0whm8lX00R7y
	4ey5gxtItyAjZooG3pNyuKC3PxZtP1LtbUMs28Tz22A9CM3jSRmuMcMeC4J5GyzWJY+ZGuRyEKM
	LV/JgvbibZjG8q3POeFafUlUnIUOfe91w2XLmDDC4EARjPKcsRy/dyRLoexuuaG1Nmd/QCamO9t
	+4voROZFtOxfHgKML5FDJsmQNW44e8AzDW30isv/ocCDLplbIipkMM8nYXl4ttRJWwLjCPYbKZv
	LtDH6KgdWEV2clgH1m2Vk6u8u/zBHQaRWDIgB8Rg8KI6YEt9uu8dx/fHTNZoxmJ+gLpdytbFeIs
	Ly3OmtVTFZXZ/gOGBT0qxgp6xSZ89k/qpLUrUfbF0JkjDKPTvfZHkOo3dfHl7DD/9xwcXJF+/HQ
	==
X-Received: by 2002:a05:701b:2313:b0:1b5:7351:955f with SMTP id a92af1059eb24-1b614f00aa8mr307238c88.27.1796927689572;
        Thu, 10 Dec 2026 10:34:49 -0800 (PST)
X-Received: by 2002:a05:701b:2313:b0:1b5:7351:955f with SMTP id a92af1059eb24-1b614f00aa8mr307192c88.27.1796927688938;
        Thu, 10 Dec 2026 10:34:48 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6156ee636sm321101c88.5.2026.12.10.10.34.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:34:48 -0800 (PST)
Date: Thu, 10 Dec 2026 10:34:44 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
        Catalin Marinas
 <catalin.marinas@arm.com>,
        Marc Zyngier <maz@kernel.org>, Will Deacon
 <will@kernel.org>,
        James Morse <james.morse@arm.com>,
        Oliver Upton
 <oliver.upton@linux.dev>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu <yuzenghui@huawei.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Joey Gouly <joey.gouly@arm.com>,
        Alexandru
 Elisei <alexandru.elisei@arm.com>,
        Christoffer Dall
 <christoffer.dall@arm.com>,
        Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev,
        Ganapatrao Kulkarni
 <gankulkarni@os.amperecomputing.com>,
        Gavin Shan <gshan@redhat.com>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Alper Gun
 <alpergun@google.com>,
        "Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
        Emi
 Kisanuki <fj0570is@fujitsu.com>,
        Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Kohei Enju
 <enju.kohei@fujitsu.com>
Subject: Re: [PATCH v7 06/11] KVM: arm64: CCA: Destroy RTTs
Message-ID: <20261210103444.00001634@oss.qualcomm.com>
In-Reply-To: <20261210110722.31693-7-steven.price@arm.com>
References: <20261210110722.31693-1-steven.price@arm.com>
	<20261210110722.31693-7-steven.price@arm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: C2Lk5nNzl8LbQjQ4B6hxY-trMrtOABK0
X-Authority-Analysis: v=2.4 cv=EvpHPicA c=1 sm=1 tr=0 ts=6b1af0ca cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=ErGfUNjkPwPtru9cnNkA:9 a=CjuIK1q_8ugA:10
 a=Fk4IpSoW4aLDllm1B1p-:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MyBTYWx0ZWRfXzIyBBcoE7VF1
 OwGp9sZ9kwkdz7ul399iDBw25Y/e2gcrRa13gcXN9zNqeb04ryD/tTA3w7KljOBNjXXtF3tggss
 P3jknLJpLyqXsRUKi/xn6LqHtQL1vCM=
X-Proofpoint-ORIG-GUID: C2Lk5nNzl8LbQjQ4B6hxY-trMrtOABK0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MyBTYWx0ZWRfX1wVw2p+CCKrs
 3cB2Fwfi6idI4tAifhqvLZVj0HoVggSMmXKgvn23DD9JhZLdccevo72xlw6WWezgWZ/75462nF2
 SD05ceoPQL0d75nLxWO9ZOA70cnT5/ioWbON04QHGqeIgMV/KpnadRxqBCM42vylFVvqltAve9C
 Ax47jAC2MdOjRem25EOMLGzrAbGd0UeaMem/h4rVlx1ae1oryfrnSVWFUPorfslHjSxlsVNFp4L
 N1XrFj7jSRUketk5NlrbDm2J0MZ0bwClj6dqfHS6RnPWB3+Kr+bE+roqUmTr7NQAKAOF68pYs1P
 oDkZLElPYlVmpG7iIuYOp9/TQzeUKPeReUUMomgJzIs7RhZWqmj5C4LJlnQVJphT4EGH8HCGdpx
 SvWZJfafndLz3HULurcucbtwywNi6DpysmLPp837+s57J64nfX9oq/D5pQYX7nuiTOMUxIO5IG/
 5so5ObdnT55kLC0qOoA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501 phishscore=0
 impostorscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100073
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_103452_383843_87FCFE43 
X-CRM114-Status: GOOD (  25.92  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 11:07:16 +0000
Steven Price <steven.price@arm.com> wrote:

> The RMM owns the stage 2 page tables for a realm, and KVM must request
> that the RMM creates/destroys entries as necessary. The physical pages
> to store the page tables are delegated to the realm as required, and can
> be undelegated when no longer used.
> 
> Creating new RTTs is the easy part, destroying them is a little more
> tricky. The result of realm_rtt_destroy() can be used to effectively
> walk the tree and destroy the entries (undelegating pages that were
> given to the realm).
> 
> REALM_DESTROY requires no RECs, live mappings, or non-root RTTs. Unmap
> the protected IPA half, then use REALM_TERMINATE to move the Realm to
> ZOMBIE. Destroy non-root RTTs before destroying the RD. Unprotected
> entries are not live and need no explicit unmap. Undelegate the root
> RTTs only after the RD has gone away.
> 
> Signed-off-by: Steven Price <steven.price@arm.com>
> 

> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> index 1f83b8390b28..94ecdef07509 100644
> --- a/arch/arm64/kvm/rmi.c
> +++ b/arch/arm64/kvm/rmi.c

> +static int realm_destroy_rtt_level(struct realm *realm, int level,
> +				   unsigned long start, unsigned long end)
> +{
> +	ssize_t map_size;
> +	unsigned long next_addr;
> +
> +	if (WARN_ON(level > KVM_PGTABLE_LAST_LEVEL))
> +		return -EINVAL;
> +
> +	map_size = kvm_granule_size(level - 1);
> +	if (WARN_ON(!IS_ALIGNED(start, map_size)))
> +		return -EINVAL;
> +
> +	for (unsigned long addr = start; addr < end; addr = next_addr) {
> +		phys_addr_t rtt_granule;
> +		long ret;
> +		unsigned long align_addr = ALIGN(addr, map_size);
> +
> +		next_addr = ALIGN(addr + 1, map_size);
> +
> +		if (next_addr > end || align_addr != addr) {
> +			/*
> +			 * The target range is smaller than what this level
> +			 * covers, recurse deeper.
> +			 */
> +			ret = realm_destroy_rtt_level(realm, level + 1, addr,
> +						      min(next_addr, end));
> +			if (ret)
> +				return ret;
> +			if (next_addr >= end)
> +				break;

Now I see the change I asked for (particularly the = part that hadn't occured
to me and only applies in an even more subtle corner case) I'm more convinced
by your point on v6 that it isn't necessary.  So if you are doing another
version and prefer to drop it then that is fine with me.

Either way
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> +			continue;
> +		}
> +
> +		ret = realm_rtt_destroy(realm, addr, level,
> +					&rtt_granule, &next_addr);
> +		if (ret < 0)
> +			return ret;
> +
> +		switch (RMI_RESULT_STATUS(ret)) {
> +		case RMI_SUCCESS:
> +			free_rtt(rtt_granule);
> +			break;


