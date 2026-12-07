Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B65606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 19:04:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FYYIq7RH;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORbrqkd0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bwUzc3h2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=juLm9/hIHDs433KVyAL/OsiqvQiOAk1m3vcxNWY5H0E=; b=FYYIq7RH6BIGV7
	gqSPWdyKY2rHJ8N2VP53++ADXWCNJNbppYOBsIemdLVNZG8k6I6MqZsEAueqkwTdhTyt110TvDzyI
	ilx44O/nWIr5jW6XDhkXt12ttcWHHN+w9V7JgRGoZu1+bPsX1wkRjehOo4sokuvnoosqARBjmmvT7
	9CLoKD28mpZPXtA+L172QYVHtpwA099ORWg4Ti79MCR8rDxRCiPitWfCbq0acDqutsxTsvC+ei81f
	vzGHNFRKu01RsZIz99NkKtrFuQr08hUtq0AHOAp2u1tAPQK1scioryJFKLwqrQ3wuI/QQf8hQkCra
	+9vIDV/+CL2ZRaXUGHpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xae0O-00000006zOB-3gl1;
	Mon, 07 Dec 2026 19:04:09 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xae0M-00000006zNm-1fwx
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 19:04:07 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7J0k8p1221530
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 19:04:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	juLm9/hIHDs433KVyAL/OsiqvQiOAk1m3vcxNWY5H0E=; b=ORbrqkd0GVQbxGXg
	2PMwxxfJOY7/jDPVS06E2Cca26QO6tSS8BD31TsVtT3Av0K85W219VjZ0IMb0D9I
	hiGa/IBOmcF8y6DAROlLQ/123mLk6WdxTYhDQpfK8dtesKOHouwxrtbtWK9fdyKD
	9qoJAdDyNa2XNIs6uwf/ilb2gY5ffonDAhyqzvxvQXoI/4Mqr+4/Q7DY8nNQMwql
	xubIhhhQmjaCeOFgxHZTHR1GpQvIAACd3cI0Ig4Fre1Me4dmEDOGh5D5JqDd2DC4
	7EawjkTUIki7to3URVJLYx4aHV9XmtFJMWsAKC0/su9dDgX0pemMNnhCFDiMEoFU
	Wnl4HA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8jhmr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 19:04:05 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f08491d837so23378875ad.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 11:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796670245; x=1797275045; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=juLm9/hIHDs433KVyAL/OsiqvQiOAk1m3vcxNWY5H0E=;
        b=bwUzc3h2yf8IIQM7Wa5nKYnM5btMwRbd9P7SS96EUz774Y7ff3/zfYtQU7WWkeF0D3
         5klc9qatBoA5IUfr0Z7j7BAkiPf/iH2cUG16BbtBTkblmUKm3EqvlWuxlFFr3B7gyNzt
         38+nTKP8cbchSUewc/WeOQfyV2U6WlDQKQXataSPslcQkY+ivpslxv4CDRyBg5KCjeE/
         GvP40IW05j3f2O5LmZIWD8l/d+3gSdvHXOoi+nTovjFSp8Zcnk7p6Kqt00GX/UO29Dcw
         sT+rc0kAjsPK2C4ccrkg4JYDfrUe1xg8d9aNwbdDtRkS8UYgGG2AwUyJcDbyDW5Jf53k
         sdKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670245; x=1797275045;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=juLm9/hIHDs433KVyAL/OsiqvQiOAk1m3vcxNWY5H0E=;
        b=DITC3V5PWy3oSCJ8oOoQRvnL9qBXbmrvqr5n+NjjGeolQdHr9TPwSOXGnVTHCZedD9
         NpzwrHdrKsiVczy2zElPle5uerAVC5ha838JdLk+/XsMEW5Cbtly3mRiehdRX49BdR4V
         EdiFVRFjWKK/iDKdyGScQd3qeXYkE5J+riVWJx8OJYtAO/2UgJSoZBdzqoLHFzqV0f76
         oYcxF6Yw1rcVNXV8LiJ3IZbrk52oWMMdtljf1QScIawJl2Zd9Jt28kI4kR2kuAURUr+z
         N3Ljld1JtSmYZ9G3+TjffGrlmJ/VEvDyVVHfcLTHBKkPex4Mu4Yf7iuBK3WRLC8kdAbL
         2GzA==
X-Forwarded-Encrypted: i=1; AL+hErE1B0q87kbnZH9A+95ySRyn+zP+EkYDDpFpqC4A3G45EVcefA0mTmgBOw7LOoXoJI3vzAPuQ5zQbYpR0JIVFk/K@lists.infradead.org
X-Gm-Message-State: AB4q+uHZogKm0BbrTkwIMdlMqHJm+gLW/HhX8gGQtYb6W8ZvTspjhqjv
	pX2EjYMS6OBwryihUQ8p2dgH+2a53rK5+WQzbY59RwbRsW/IwPnb6VBYkpPcWEH8pYJXxUCNdu5
	gjbQH33dvE1CsBb/8YA4gZqF6sr8MomSo2QupPhmQSZbRQ/2wjs5cVwVqTwlFIJRccSk+OPRToJ
	aG0Q==
X-Gm-Gg: AZFdTZcIlXR7cWpPkKzkCWVIyoNaGJk6hASIjdO9GSPbvDpsGV9Uur4dhgRGyPJwJja
	mu8W9Ma88Q7/3u5Pbi7W4FGjBWw4Vt8A5OjnpG8phudXVzSm7DuV4k3fq4qQ9dE8MyK9Em4Ziwv
	mOgEs0I8tLsbR9NaxHtfylNCLwPi4xhLoRhD4JjeEI+tb15JbqCEJ/VvHazqvcoodJrl7sacrub
	1VJMO0MzdWxNzOdJmwf2vGLy7vDgA8kq8470flcjlcD1+rZWZDiLLx9dvh/ZXAVzLPpSyKUje0o
	sONeXeSn9CvsQ0jGiksTfA9k0c0wOtFc5Oh90Ect5Tlr82XCS8oBmmJo3TyaZfgHnYbTcrHrlI7
	bYbc8PeByWzUWdaTaE7V9UmfaHZf5chn7abXju9KlGY1LD68LuA4WFRmr1NMulhkOMm5OU8Ql
X-Received: by 2002:a17:902:e541:b0:2f1:9311:2da0 with SMTP id d9443c01a7336-2f1ba1a5ceamr102507005ad.65.1796670245119;
        Mon, 07 Dec 2026 11:04:05 -0800 (PST)
X-Received: by 2002:a17:902:e541:b0:2f1:9311:2da0 with SMTP id d9443c01a7336-2f1ba1a5ceamr102506575ad.65.1796670244390;
        Mon, 07 Dec 2026 11:04:04 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c609sm54856515ad.34.2026.12.07.11.04.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:04:03 -0800 (PST)
Date: Mon, 7 Dec 2026 11:03:58 -0800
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
Subject: Re: [PATCH v6 06/11] KVM: arm64: CCA: Destroy RTTs
Message-ID: <20261207110358.00003dbf@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-7-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-7-steven.price@arm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2NSBTYWx0ZWRfXwHmjHHXm2CDw
 r2psTUwf1uqyDPaIXYs2cM9svF/7RQMOKET5cVcWUFEZ+xOi1/25I40NoKzV/z3+z2yJ2WAAH5Y
 iIPANnkr18bxRRbuaqEP3reFg0jBE34=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2NSBTYWx0ZWRfXzvL3P6neTea8
 ZDWP8ju80Uv+Pz6JgOfL/OAFp/Sgab47+c12ZQr7tpG3/xqfrhh9BEYR56nTnr3cUPftFftF5ZT
 vaCbclL1w5HmFj4+0qkRs1QcxNAbgIPSmc+G+5vbgXDWWTr6oRv8Z5tw50t7s7SsMYl71OBQqlJ
 46/Ti9Pm6QD3HtUEbfx4qTVlzz4/8BzuuUuLzlrfmUurDOcm86hGgKIAvroSm/HsCyu7+S7DIx2
 oNWmTyECfhqJN3twzHqgVLKYJglU/gUNpLNYxyT2QyFYw5wKPvDTME3GRG3vYj1pq3tg9UnQtSv
 2R/onFlKWYDkuaY7pm882LrVhNpvGRsmZ8ahJaTb7/j8DslmZr+b1uJFALgwiNXlZWtjeE+bcaa
 6GMgx8tP0fyKZ4eFW88DNsKeALiKi1yINsbSJ0oVmpo7RYc4dS0csRB4UjeYuw+B25Hc/iD27CP
 b7IOeL9I/p6MDo2z6+Q==
X-Proofpoint-GUID: 2IEqN-1bikB5_O-_0fnETUp28cmO7Ut6
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b170325 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=7CQSdrXTAAAA:8 a=N_T-k97jLl5lk9PFsgIA:9 a=CjuIK1q_8ugA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: 2IEqN-1bikB5_O-_0fnETUp28cmO7Ut6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070065
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_110406_464457_164E9698 
X-CRM114-Status: GOOD (  37.64  )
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

On Fri,  4 Dec 2026 11:57:13 +0000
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

One of the corner cases below took more reasoning out than I think
it needs to.  Maybe for that unaligned last chunk an early exit
would be better than iterating off the end and relying on the final
call being a noop.

More than possible I'm missing something though!

> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> index ee16f5364b9a..f176ea9184d7 100644
> --- a/arch/arm64/kvm/rmi.c
> +++ b/arch/arm64/kvm/rmi.c

> +
>  static int realm_create_rtt_levels(struct realm *realm,
>  				   unsigned long ipa,
>  				   int level,
> @@ -143,6 +167,125 @@ static int realm_create_rtt_levels(struct realm *realm,
>  	return ret;
>  }
>  
> +static int realm_destroy_rtt_level(struct realm *realm, int level,
> +				   unsigned long start, unsigned long end)
> +{
> +	ssize_t map_size;
> +	unsigned long addr, next_addr;
> +
> +	if (WARN_ON(level > KVM_PGTABLE_LAST_LEVEL))
> +		return -EINVAL;
> +
> +	map_size = kvm_granule_size(level - 1);
> +	if (WARN_ON(!IS_ALIGNED(start, map_size)))
> +		return -EINVAL;
> +
> +	for (addr = start; addr < end; addr = next_addr) {

As previous up to you but you could do

	for (unsigned long addr = start;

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
> +			ret = realm_destroy_rtt_level(realm,
> +						      level + 1,
> +						      addr,
> +						      min(next_addr, end));
> +			if (ret)
> +				return ret;
> +			continue;

I'm a little confused by this path. If next_addr > end is the reason we entered
here we destroy the next level, then when we continue here we set
addr = next_addr and there for come here again but this time addr is past end
as well which seems odd. Maybe if this is that end (rather than the start of
the loop where align_addr != addr applies) a break is appropriate?

I assume is functionally fine as is because that extra realm_destroy_rtt_level()
call will just be a noop.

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
> +		case RMI_ERROR_RTT:
> +			if (next_addr > addr) {
> +				/* Missing RTT, skip */
> +				break;
> +			}
> +			/*
> +			 * We destroy the RTT range for the full IPA

wrap to 80 chars.

> +			 * space, after everything is unmapped. Also we
> +			 * descend down only if we cannot destroy a
> +			 * top level RTT. Thus RMM must be able to walk
> +			 * to the requested level. e.g., a block mapping
> +			 * exists at L1 or L2.
> +			 */
> +			if (WARN_ON(RMI_RESULT_DATA_LEVEL(ret) != level))
> +				return -EBUSY;
> +			if (WARN_ON(level == KVM_PGTABLE_LAST_LEVEL))
> +				return -EBUSY;
> +
> +			/*
> +			 * The table has active entries in it, recurse deeper
> +			 * and destroy the RTTs.
> +			 */
> +			next_addr = ALIGN(addr + 1, map_size);
> +			ret = realm_destroy_rtt_level(realm,
> +						      level + 1,
> +						      addr,
> +						      next_addr);

wrap to 80 chars.

> +			if (ret)
> +				return ret;
> +			/*
> +			 * Now that the child RTTs are destroyed,
> +			 * retry at this level.
> +			 */
> +			next_addr = addr;
> +			break;
> +		default:
> +			WARN_ON(1);
> +			return -ENXIO;
> +		}
> +	}
> +
> +	return 0;
> +}
> +
> +static int realm_destroy_rtts(struct kvm *kvm)
> +{
> +	struct realm *realm = &kvm->arch.realm;
> +	unsigned int ia_bits = realm->ia_bits;
> +
> +	lockdep_assert_held(&kvm->arch.config_lock);
> +	if (WARN_ON_ONCE(!realm->stage2_unmapped))
> +		return -EINVAL;
> +
> +	/* Root RTTs remain until after the RD has been destroyed. */
> +	return realm_destroy_rtt_level(realm, realm->start_level + 1,
> +				       0, 1UL << ia_bits);

You've used BIT() for this elsewhere. Why a bare shift for this one?


> +}



