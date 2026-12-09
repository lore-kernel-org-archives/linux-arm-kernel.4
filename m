Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E776A606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 22:51:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S+RGHtPJ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FhVlPKnV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=crK80tIt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=38zeLwoIAmsqIW8YOQ450ZI4U0Cc88gTqTjUYRCVLDE=; b=S+RGHtPJJAayLc
	YFCalmDNqzMC3XVzWBSyUhicmZcyQnmJKnWCfKCXX2baWCK4wsXWOewPhDzTNqaj7j0q3cmbbq1O/
	OH5kUzUmDtIzpDoC1mJt09NwFy7erohWd+upsywiT05mBFZXEcJ7SiP6b4Q+pwcKj3e/iRMjPQ8Y3
	nDTWFS4e9KVTIhDAkxTEmI6odH9sr2T3SJcJtL8EL2QD+uRIyN0GgxVEjYkYnJKwr7t84qzrKiADb
	Cb4s6un1l+sePMyoxI384FBB/8d1o0OFgY+F7ORfEzU8jSlNpB92QrH4O7MZqGXF2H12sz+gDfe31
	nelFcoejmcWZd0o81ALw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbQV5-0000000DPXP-2iSz;
	Wed, 09 Dec 2026 22:51:03 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbQV3-0000000DPX5-3DR6
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 22:51:03 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9H9UCi3135467
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 22:51:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	38zeLwoIAmsqIW8YOQ450ZI4U0Cc88gTqTjUYRCVLDE=; b=FhVlPKnVtgCRNdXZ
	Y/B1V0+SY2PtdrgZrYhNWZCNykxlecTjsxjIeR6+3xhye8JPalmpeA7uAlRQTZ7Y
	VdwjTNtzxgiD0ZiM4/Zcic8VtSPboe52cfpJFx0SJJWBdxrEHZQj3SMoe5kLOqfo
	6kraOnm/2bHO3NVm4i0ZlyN8vhuXMltLdTSvvKcWnxt+RwER16MgqL6VcCa4p5Bi
	nE9hyp2biaY68xODstsduDm7FLPWFfjnrB7oCZZq+YbxarTHi89qqjpZGUEAwBpu
	C5M6nCnHIENtOdQDbJhbOEVZgD5igPVpS9rOnxU5VrT2vgOu1q4aXYaDsgmAgps2
	62KAVw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb521bdt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 22:51:00 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-387504b29bfso4353675eec.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 14:51:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796856660; x=1797461460; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=38zeLwoIAmsqIW8YOQ450ZI4U0Cc88gTqTjUYRCVLDE=;
        b=crK80tIto2cZzF0zejvlzPIvyNZ9YrTKfPOzqaFzHTm4zML/kR/vK6qfb9ABEYNZFc
         zpAJkjPV8PPFjMe8I+Qa/X/sw0LsU8DrX/tPSgeneEHfD8yqN6YNHLEJ0P78x4SK8cm3
         Le/FRJg3uxS+YEaIWPxQpxqRAQ4A+VZ8WDqkZPhdF69qCxeEpY8uE3VbV1rQCJ/EzWuQ
         q6HcQfOalvszf9aHOBrdyPjgGudjtI2pc47C4BeUh4Xs5rKTLlYnlIYQU0NDX4uaAO4j
         PGI38IvL8Yp2kYcODt0KG3YHCqNJef2/W+sye/JlSiPe06ZME5f8YvJM8KlOgtfENdNH
         riqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856660; x=1797461460;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=38zeLwoIAmsqIW8YOQ450ZI4U0Cc88gTqTjUYRCVLDE=;
        b=bo5QWy6rOeoGOjRDfEct7gJQe52bAef7wRJm9DjnDV6KU32xwTgSNVCQJxvHsCmLZO
         NC634gsG0STx64c/1mukPsAdJbtcFcB0mi77E2RkyFtMB77OwQrZYIG3xJ9zRaEtlLeQ
         YB9tmw9Oej9Rm4aPkDFUAM0DuzhSsQDAznh2/tBm7vf3323q+M4kQicy5PxMOyordrnQ
         flL7IFpBavnUFBN3ey8GKWPKeeIcE1MQV+VJToossT0aaqeKvPJjX0HFI3uSb6n0zEhv
         lbfCJHPQuu0mTuRfez5g+zha7BIMOwYcuteJhqnupjQQeakArQgCB3DON4hOG210fU4u
         5Oqw==
X-Forwarded-Encrypted: i=1; AL+hErGr1cmGmMqxUmB8UK884m1scD5o2Z57smaFpXmEQxHAqipRdYDpGH4k27f0F81Qa0Yen/vBS0sUzwKWiwO2icam@lists.infradead.org
X-Gm-Message-State: AB4q+uFEKMWdttJ3YOz+qEpOKKooseSUq8I4fUFd1k8AmK8oblkg7Uy1
	ihiYPjVqF8RpEKH+o3g+c/r7aIpgFhEbiib5b/V0Hp21+83nP3gS04pj5EDPzMRIKRNgQ5lnUJq
	tJlSB3H3hQY8rj4bpQO7M9BQWy5cf2amnFmb4zJUQNXz9nndLIEityXHqnMQbBqbiGu59+q+x8L
	V+rg==
X-Gm-Gg: AZFdTZev7WPR7EZ96Per9p9IMcyG4Hm0D+JF+Py7nHH/nQpTs89JlgMVr7Qh3vyCBOn
	Eth5q/Syi6ocTGyD+xPh0N00NI5vuXoa2ZCqmBBD7YY0f8z1Ap+StrX3GmADRq4tV2uALwkBeZ6
	+DmV48BVCayNI3LddnRJ3l/tHA4b1m5GcfdtRZLcOYTK2H43++EJ36w9d3KwOtCLNSteVN19bgf
	XWBRtTvQdzoGA3zUGEanFF8P52SNA5Zl/LtC7E9baFgJy7W+klHn7Ntee9E8SGt+TSgz/U2UntX
	6vmV5hrmmP16aw72+KFrGvmH89fvmxFVYLY2JESBnJE/JQS8K8RbOZfqBubtoUqscFWh51wYikr
	taSmuyKsAqYyof3ASb64yJYehGxMQtUksfw4cXioPc9j2dVyF6lEnGr8foVbCZdiyRmlr6mnB
X-Received: by 2002:a05:693c:41db:20b0:387:4a97:57a7 with SMTP id 5a478bee46e88-389bc36af5fmr4118520eec.22.1796856659494;
        Wed, 09 Dec 2026 14:50:59 -0800 (PST)
X-Received: by 2002:a05:693c:41db:20b0:387:4a97:57a7 with SMTP id 5a478bee46e88-389bc36af5fmr4118480eec.22.1796856658893;
        Wed, 09 Dec 2026 14:50:58 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef2620dsm12149887eec.6.2026.12.09.14.50.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:50:58 -0800 (PST)
Date: Wed, 9 Dec 2026 14:50:53 -0800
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
Subject: Re: [PATCH v6 10/11] KVM: arm64: CCA: Support runtime faulting of
 memory
Message-ID: <20261209145053.00004e24@oss.qualcomm.com>
In-Reply-To: <035fc182-54bd-46bc-975d-49351fb5eb85@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-11-steven.price@arm.com>
	<20261207114242.00001070@oss.qualcomm.com>
	<035fc182-54bd-46bc-975d-49351fb5eb85@arm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: pumBJ3seeVeU9gb9y_L4sGJY-8OL4ld7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA4NyBTYWx0ZWRfX0AxoFRGm3NZ6
 Hd6Pt34UHsc2wJBncn7extiaC0GihYjaFfnBJPrOgMRk6E+olq3/aw+NdymrDJn0wkOgy1dYKr9
 0KL7+3M6KU+2WBb543zRUqI6jkxcfIT9yM8ImyRyc7XuvUGMaiLp/6npfCHuLoP7rr/IyBTA4av
 FPR54FMO+vrY17JaWHJDS9LdI9cNapzY+LeCl7eTcoEwULKKfehpjND3yuPbolxV5OhzDcZ1UCa
 gjCdkZo7QEaCVZDdoBENFtGC+XGoO3tTk7UzFIi7Z40rv3pmZxvkATQ+qF0lN5FbBykFUS76aeG
 gdWCHwIUrLDz07dtNNTpocpU+ZhmGJLCSdfR9Cba1v9kmPSJeMpHlSFT+ct8mngr1PxmD/F2q9E
 lN1ekcbtRdDdGSs4NIdRd82hGVqoceI8G3zV8hZWGmsEmK+FZ4Unt2/o8R0UweKxYoilnsxRtwI
 20cTQgvH0LJb77ABuKg==
X-Proofpoint-ORIG-GUID: pumBJ3seeVeU9gb9y_L4sGJY-8OL4ld7
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b19db54 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=Pwi7KILTxPg82jhz0mAA:9 a=CjuIK1q_8ugA:10 a=O8hF6Hzn-FEA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA4NyBTYWx0ZWRfX6Yw0DTtcJ9Y2
 bXpL8cKPpRKV90z6d6+cYKWoBXr9OpGLrUahZz1bWLrLozZEBeKv9GCMJbIMm4OwRLZ2BLFh2LI
 GGFnBRARK/LiIu4P+ypgDFDrwsyRhmk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090087
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_145101_930705_B2B866CC 
X-CRM114-Status: GOOD (  21.24  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> >> +static int realm_gmem_abort(const struct kvm_s2_fault_desc *s2fd)
> >> +{
> >> +	struct kvm *kvm = s2fd->vcpu->kvm;
> >> +	bool write_fault = kvm_s2_fault_is_write(s2fd);
> >> +	bool exec_fault = kvm_s2_fault_is_exec(s2fd);
> >> +	bool is_private;
> >> +	enum kvm_pgtable_prot prot = KVM_PGTABLE_PROT_R | KVM_PGTABLE_PROT_W;
> >> +	phys_addr_t mapped_top;
> >> +	kvm_pfn_t pfn;
> >> +	gfn_t gfn;
> >> +	u64 mmu_seq;
> >> +	void *memcache;
> >> +	int ret;
> >> +
> >> +	memcache = get_mmu_memcache(s2fd->vcpu);
> >> +	ret = topup_mmu_memcache(s2fd->mmu, memcache);
> >> +	if (ret)
> >> +		return ret;
> >> +
> >> +	gfn = kvm_gfn_from_fault(kvm, s2fd->fault_ipa);
> >> +	is_private = kvm_realm_is_private_address(&kvm->arch.realm,
> >> +						  s2fd->fault_ipa);
> >> +	VM_WARN_ON_ONCE(write_fault && exec_fault);
> >> +	VM_WARN_ON_ONCE(is_private && kvm_s2_fault_is_perm(s2fd));
> >> +
> >> +	mmu_seq = kvm->mmu_invalidate_seq;
> >> +	/* Pairs with the smp_wmb() in kvm_mmu_invalidate_end(). */
> >> +	smp_rmb();
> >> +
> >> +	if (is_private != kvm_gmem_is_private_gfn(kvm, gfn)) {
> >> +		kvm_prepare_memory_fault_exit(s2fd->vcpu, gfn_to_gpa(gfn),
> >> +					      PAGE_SIZE, write_fault, exec_fault,
> >> +					      is_private);
> >> +		return -EFAULT;
> >> +	}
> >> +
> >> +	ret = kvm_gmem_get_pfn(kvm, s2fd->memslot, gfn, &pfn, NULL);
> >> +	if (ret) {
> >> +		kvm_prepare_memory_fault_exit(s2fd->vcpu, gfn_to_gpa(gfn),
> >> +					      PAGE_SIZE, write_fault, exec_fault,
> >> +					      is_private);
> >> +		return ret;
> >> +	}
> >> +
> >> +	kvm_fault_lock(kvm);  
> > 
> > Worth a DEFINE_GUARD() to make our lives easier?
> > Perhaps a follow up though given those patches sometimes attract more attention
> > and argument than you may want to today.  
> 
> I'd prefer to handle it as a follow up - and get this series progressed.
> I can imagine arguments since there's an if() in the lock/unlock functions.

Sure follow up is fine.  The guard would be on the outer object so we
shouldn't care what lock type is taken under the hood. But indeed
a question for another day!

> 
> >> +	if (mmu_invalidate_retry(kvm, mmu_seq)) {
> >> +		ret = -EAGAIN;
> >> +	} else {
> >> +		ret = realm_map_ipa(kvm, s2fd->fault_ipa, pfn, PAGE_SIZE,
> >> +				    prot, memcache, &mapped_top);
> >> +		if (mapped_top > s2fd->fault_ipa)
> >> +			ret = 0;
> >> +	}
> >> +	kvm_fault_unlock(kvm);
> >> +
> >> +	return ret == -EAGAIN ? 0 : ret;
> >> +}  

> 


