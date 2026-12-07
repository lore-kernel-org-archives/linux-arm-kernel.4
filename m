Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD7E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 17:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hWhiq+82;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bwBmDp7w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YRdd8/6H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rovCWc8fRLJFaj3jwBnHa+pOnmNwZzT521InUhOsaIo=; b=hWhiq+82U3ipx9
	Q2MwOano2ONrwRQSOEE0VoQmyjBE5boPDPXNh31yqzS0I6u0mZnLowU043vN7NoR7ehd7MhJHioFE
	hQW0b/Rex7hh4fcit9bM03cGscsP17l5GZLL1SF0gWZgx1d0GkRdiXWjMsqSL/cGCkTDq+p4KjMHU
	OdRShaFjP5fMPrWN3inKHig6LtxyNpHtnUOUZvD2Rxszl8wyprDENBH/Fg/n/A06PJzAUyqQr/Txr
	CezarVHMyyizQwZ3mn5R/nixCxeOVEGDZFGgL1F96fmgX2Vq9ODQR+RupVYED1Eh4QZGNapXUsIdj
	lpeNS+eUh9V1zZKMIo9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacUa-00000006ga4-33jn;
	Mon, 07 Dec 2026 17:27:12 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacUW-00000006gZ3-2f77
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 17:27:11 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVHlH3215944
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 17:27:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rovCWc8fRLJFaj3jwBnHa+pOnmNwZzT521InUhOsaIo=; b=bwBmDp7wZpEpGJgD
	n6+XhDokwtz1fXAFdv82PZvc1IjbP57U+/DhzFFv2bJIKb4H5M0ZOhfcZ5MvbpGH
	deQGChgWZ8Iw+/MBJxkGDcdf6Tc8TdOYw8KzUt/fdtTJc4BQJ9C9eHfBFP6pZwBe
	apsOFVH4fszYrxq2fVA2lQemK1bloUk3FOR+CVSVyEaQoqdgZPh2+qsGwW7OludQ
	52+6RZZatle8lM+clvAvgHIcJB4iKMP4gIb8LeUdcKzOBz1LUAwIwISvkDWY5nIn
	VozE6z4n6Ymdwjceiq93hs54chXMnfVhgWn/TzE225Ppjdiv8AxsvL++j0+IXDfH
	yy9a7Q==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0u335-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 17:27:08 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1383723dfddso4991014c88.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 09:27:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796664427; x=1797269227; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rovCWc8fRLJFaj3jwBnHa+pOnmNwZzT521InUhOsaIo=;
        b=YRdd8/6HvDG8lCfmHCXEaUMDP5fIKoNdo+cefgvY0tUoNRMdAKR4qBbpyoBaWpOHRW
         zFnY9WhNOWc6vQoOCej0qWCLYKdi55HURHHZSVYmJTEvWcydVgd3nM+On1nAL6+lCMmE
         +x3uujzl6vrrb0TsJy1yEo0fk4X+aaXNjarU/pWeRutrJn8UoXO/N8CFNCDQxDNlHbnv
         gocbp7PAb71CZ9m2zAPzJzwvU6XJSbP/xGbUfdKd6JIN8584oEW6Sy0LbccvgZwrEIj4
         XQfWqv3fm+ySsq1JUqt8eme/Z3ukQ5hMrNBAeUQej9Io8TuCCibnYYIo03m6L52C71/k
         vc+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664427; x=1797269227;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rovCWc8fRLJFaj3jwBnHa+pOnmNwZzT521InUhOsaIo=;
        b=x77LL1dRE+M0oz1gVuI4reR22i9RTaRvjmT+vopkHb+PloMxwl8mI+D4qq8hDCgB74
         pJeCiiLLd63IYAGNue1tlFKXz3DZXkbu+eR48BL+5MFER7omCpyZEirI9SN9yp0M7FVo
         bpX5sDNJTUm7O9YwdbV7isbOAgvLFalhmkUtymqe6ktfGK3qIIme0YJceJkdT32GOOJt
         avrswGz0+zAzPZxzceYPeFcyJ51js6emqvYdTN4MTO2Op8+b/43WuZh8tTkaqRAeivbo
         xpyHv9a2jk0YhTio5pr1PDSvTmTfyl4vtTPbpkQgQ86WKORjN3B/JqqFH7nnBGDbagpJ
         5h/w==
X-Forwarded-Encrypted: i=1; AL+hErFFp61Bg37xBQsi5Km9zJAz4jhPYBw8+DTvYV0DNbFi103H/oPy3DRvVmnEtLD9v3185/555xhNlSL7rYKivs0k@lists.infradead.org
X-Gm-Message-State: APuU4Z+jV7RYVVuTQAcuHKtC/BI6HHunj8e3Oq0hbSX6G2//YzBF/DsC
	RQKXgScaf4YC/lR1UIC/L1nyeqg6zcePGpMX6QO5FnD4KABSnqkOJ8liwBxglfePcXuNHcWIo6j
	5r8pK6U4OnzZ54C59Cf9n1y+KFCWmM1V18kMfdk+1WD0f56r6KOAgBZb4jXlwkgLRJgVBPEdpsA
	PQrQ==
X-Gm-Gg: AZFdTZfDd1sg8c1H0tmMlrPb0IOICPlY99pWMfRFTO3s22NScJkqfn/JdOOHyZzGTbN
	Dz6dMehicHQ/DpUwdgkuxl5laK5nInMw0zvMJ6JzRFJvBSTZriMg4Qap9eYk/zFyg1qYo9XkxFK
	6tiWSLRNA1jLdQJ5GnoxCeQ+h/hlq9GbjvT0NtLeDRHgZRwEX/wGC3O3gBc6s/yQIEouoiJxori
	In38asODMmozkCIIicyJvf62z68NYmItR1ZKw89MtzsOo23okFko73ozG2M4VSG6Y0Tdg5U148f
	nUPA/FeJvZadlyvQoXbUOPCK4HlOkTkul9Qk3pxL0qmaGTyl+nkRokmzk8ax7RDg7nyeHZ9l+pR
	MoJvog386LPaDyaP1KgO18ocH+j0bpxgodADR7lMs2hQ42Wz5jbifTYoRoj+YxuntyBfQld0b
X-Received: by 2002:a05:7022:b152:10b0:1b5:8f84:57c1 with SMTP id a92af1059eb24-1b5d70f632bmr10662037c88.21.1796664427324;
        Mon, 07 Dec 2026 09:27:07 -0800 (PST)
X-Received: by 2002:a05:7022:b152:10b0:1b5:8f84:57c1 with SMTP id a92af1059eb24-1b5d70f632bmr10661993c88.21.1796664426775;
        Mon, 07 Dec 2026 09:27:06 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6480265sm38740832c88.14.2026.12.07.09.27.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:27:06 -0800 (PST)
Date: Mon, 7 Dec 2026 09:26:59 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
        Suzuki K Poulose
 <suzuki.poulose@arm.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Marc
 Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>,
        James Morse
 <james.morse@arm.com>,
        Oliver Upton <oliver.upton@linux.dev>,
        Zenghui Yu
 <yuzenghui@huawei.com>,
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
 <enju.kohei@fujitsu.com>,
        Fuad Tabba <fuad.tabba@linux.dev>
Subject: Re: [PATCH v6 01/11] KVM: arm64: CCA: Introduce Realms
Message-ID: <20261207092659.00002784@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-2-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-2-steven.price@arm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1OSBTYWx0ZWRfXzji16S6rs8x7
 tM1YZTwkVNGuMOyp1Og+CVoo/kIgwvvNT1I4aAW5aqZTsijzYmfcwthNfz2rqplgdGFIC2Axc4u
 k9oOlwBcGG3QspAXJmlCWd3YJxORB5SVlhFq19w6Dnt1ukQ7Aas0B+sXcAlGd9d0qj2ZhpwH6ch
 2Qvz+E0sldFIEFHEPSLXi2ajvIonsZsj0MWkoqkXJBFjQ5U/saB5C4tL7Lsoaq4PPeHejYB08cp
 Pk/v8bTJsDbTF1lwYeC7bMFwKCE131jnaEpCOR6l/4OmR/i5cgrLV4296ptXqZ93MraQu4SluL1
 9uMAjFFi5YCaFXn1cru1GAIHT65uPa8LqP3WDB9HHD0XMlTuhfBLU2dQeFmcGv+IJgadUdSM2gv
 hAJferjieM4LMnkovVv0TUxP1fP95BqvhBmrnqZzMJoFIvCQzVGx7MuDJnVVpEqY0XJEfcYykcI
 F9Wtz/JfwM4o3GdkHYQ==
X-Proofpoint-ORIG-GUID: 289otYXTVK1kMFLZ89TlwU2UejkciPch
X-Proofpoint-GUID: 289otYXTVK1kMFLZ89TlwU2UejkciPch
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b16ec6c cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=_pEN6Og6HzJnBrj4nYkA:9 a=CjuIK1q_8ugA:10
 a=vr4QvYf-bLy2KjpDp97w:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1OSBTYWx0ZWRfX5OnhKaWtBBz+
 pjzRDPyxaIWlLt1nDBLS6lgZt58J6xpJqKLPFvg8DiKF6rUmEY9InkZEE23slhScRB2+TJTTY0S
 Iqwqr8NDQLceE+tly2gBQV59aNoc5OA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070059
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_092709_390943_624EA8F7 
X-CRM114-Status: GOOD (  25.81  )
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

On Fri,  4 Dec 2026 11:57:08 +0000
Steven Price <steven.price@arm.com> wrote:

> From: Suzuki K Poulose <suzuki.poulose@arm.com>
> 
> Introduce the Realm VM flavor and per-VM state tracking. Realm and
> protected pKVM states are mutually exclusive, so share their storage
> in kvm_arch. Update pKVM callers of the protected VM helpers to
> check the VM flavor.
> 
> Realm VMs cannot be created yet; RMI initialization and the creation
> UABI follow in later patches.
> 
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> 

One really small thing inline. Otherwise looks good to me.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Some colleagues have been testing this for a few versions now but I'll
leave them to provide those tags.

> diff --git a/arch/arm64/include/asm/kvm_rmi.h b/arch/arm64/include/asm/kvm_rmi.h
> new file mode 100644
> index 000000000000..67f16793b4d0
> --- /dev/null
> +++ b/arch/arm64/include/asm/kvm_rmi.h
> @@ -0,0 +1,59 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +/*
> + * Copyright (C) 2023-2026 ARM Ltd.
> + */
> +
> +#ifndef __ASM_KVM_RMI_H
> +#define __ASM_KVM_RMI_H
> +
> +/**
> + * enum realm_state - State of a Realm
> + *
> + * Mirrors the RMM's Realm lifecycle states where they are meaningful to KVM,
> + * with REALM_STATE_DYING being a KVM-internal state used to prevent further
> + * requests while teardown is in progress. KVM does not track REALM_SYSTEM_OFF
> + * or REALM_ZOMBIE separately as they naturally lead to teardown.
> + */
> +enum realm_state {
> +	/**
> +	 * @REALM_STATE_NONE:
> +	 *      Realm has not yet been created. rmi_realm_create() has not
> +	 *      yet been called.
> +	 */
> +	REALM_STATE_NONE,
> +	/**
> +	 * @REALM_STATE_NEW:
> +	 *      Realm is under construction, Realm Descriptor has been created,
> +	 *      but it is not yet activated. Memory may be populated.
> +	 */
> +	REALM_STATE_NEW,
> +	/**
> +	 * @REALM_STATE_ACTIVE:
> +	 *      Realm has been created and is eligible for execution with
> +	 *      rmi_rec_enter(). Memory may no longer be populated with known
> +	 *	contents.
> +	 */
> +	REALM_STATE_ACTIVE,
> +	/**
> +	 * @REALM_STATE_DYING:
> +	 *      Realm is in the process of being destroyed or has already been
> +	 *      destroyed.
> +	 */
> +	REALM_STATE_DYING,
> +	/**
> +	 * @REALM_STATE_DEAD:
> +	 *      Realm has been destroyed.
> +	 */
> +	REALM_STATE_DEAD

Really trivial thing...

Whilst you may expect there to never be more states, it is common convention
to add the trailing comma 'just in case' unless it is a terminating entry such
NUM_STATES that must always be at the end.


> +};

