Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE97606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 13:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=teDx3Xhi;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Mdvp8C/z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DC4a5w2Z2HPHOKjOlxORLX/Q56jmd9GS8p5L15BGEgE=; b=teDx3XhikOGEQE27qRPdde4jel
	d0Qw31F9GIcUoCAXfRqLaTwA0dTbZJhUE5Nht+pfdKXEbZEXB9G7DpwQP8mLLU7M3YBodJ3XNFrFr
	2yTxIipOJGxohyu66B+IdmxAUT4z09Q2RdaLk0LMfCScigPhHKnYEvNLoI74Sx4raPZi1hisQN+0X
	/7G1jkyN/V2EgJ5hIiDacSPQexlizuEPOJz9RDkPlYEOAAMslcUqX7Wg0ndHCmgiUcX/Z1i5Kv4OW
	j9PUHmTLvvH/sVBcxpMhSmN4raGgjsVcwB7HGrYXwFOFkS8LRNlkFs7ZM9aj+UzaLnnZo4XTgDukk
	DMYkZyqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNcF-00000008A9m-1P3X;
	Tue, 01 Dec 2026 13:09:51 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNcD-00000008A6Z-1dzE
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 13:09:50 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 32BD0152B;
	Tue,  1 Dec 2026 05:09:45 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 54F423F7D8;
	Tue,  1 Dec 2026 05:09:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796130588; bh=nedqgT3IpP6JTwCIca23Lsxz0hFXjakAv15QZXvgwMg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Mdvp8C/zt9D8IIRKv7LMqvX8az4INlszPUXMlozHl+VrsU6Byk7gWgIGMadqxyCbg
	 KJ5ghjV9F5LhImuA+ZG3HhAlaBTMFPt2IviV6mFM3IKoIzlDl8pbp/Vea+/UH4xUz/
	 OokzVqBLSi/pc6+lvJ5qlXLkPF4mvFDA24/QnTLg=
Date: Tue, 1 Dec 2026 13:09:42 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-acpi@vger.kernel.org, acpica-devel@lists.linux.dev,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>,
	Suzuki Poulose <suzuki.poulose@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sami Mujawar <sami.mujawar@arm.com>, thuth@redhat.com,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
	Pawel Chmielewski <pawel.chmielewski@intel.com>,
	Jiri Pirko <jiri@resnulli.us>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>, Len Brown <lenb@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH RFC v3 7/8] attestation: providers: introduce CCA Guest
 attestation provider
Message-ID: <aw7HFiB-fgaf69_R@e129823.arm.com>
References: <20261127-arm_cca_mr-v3-0-df3230afce8f@arm.com>
 <20261127-arm_cca_mr-v3-7-df3230afce8f@arm.com>
 <yq5abj755g1o.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <yq5abj755g1o.fsf@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_050949_509199_49C09B21 
X-CRM114-Status: GOOD (  17.15  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Aneesh,

> Yeoreum Yun <yeoreum.yun@arm.com> writes:
> 
> > Introduce CCA Realm Guest attestation provider for retrieving:
> >
> >   - RIM, REM0-REM3 measurement registers.
> >   - CCA attestation token
> >   - CCEL event log
> >
> > used for CCA Realm Guest attestation.
> >
> > Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
> > ---
> >  drivers/attestation/Kconfig               |  10 +
> >  drivers/attestation/Makefile              |   5 +
> >  drivers/attestation/providers/cca_guest.c | 582 ++++++++++++++++++++++++++++++
> >  3 files changed, 597 insertions(+)
> >
> 
>  [ ... 507 lines skipped ... ] 
> 
> > +static int cca_guest_attest_drv_probe(struct arm_smccc_device *sdev)
> > +{
> > +	int ret, objects_count = 0;
> > +	unsigned long lower, upper, digest_size;
> > +	long max_token_size;
> > +	void *eventlog;
> > +	size_t eventlog_size;
> > +	struct cca_guest_attestation *cca_guest_att;
> > +	int ccel_obj_idx = 0;
> > +
> > +	ret = rsi_request_version(RSI_ABI_VERSION, &lower, &upper);
> > +	if (ret)
> > +		return ret;
> > +
> > +	ret = cca_guest_hash_init(&digest_size);
> > +	if (ret)
> > +		return ret;
> > +
> > +	max_token_size = cca_guest_get_max_token_size();
> > +	if (max_token_size <= 0)
> > +		return -EINVAL;
> > +
> > +	eventlog = cca_guest_ccel_init(&eventlog_size);
> > +	if (IS_ERR(eventlog))
> > +		return PTR_ERR(eventlog);
> > +
> > +	pr_info("CCA Realm guest RSI version %lu.%lu\n",
> > +		RSI_ABI_VERSION_GET_MAJOR(RSI_ABI_VERSION),
> > +		RSI_ABI_VERSION_GET_MINOR(RSI_ABI_VERSION));
> > +	pr_info("Maximum Attestation token size: 0x%lx\n", max_token_size);
> > +	pr_info("Eventlog Size: 0x%zx\n", eventlog_size);
> > +
> > +	cca_guest_attestation_evidence_objects[objects_count++].max_length = max_token_size;
> > +
> > +	if (eventlog && eventlog_size > 0) {
> > +		ccel_obj_idx = objects_count;
> > +		cca_guest_attestation_evidence_objects[objects_count++].max_length = eventlog_size;
> > +	}
> > +
> > +	if (WARN_ON_ONCE(objects_count > ARRAY_SIZE(cca_guest_attestation_evidence_objects)))
> > +		return -EINVAL;
> > +
> > +	cca_guest_attestation_evidence_caps.objects_count = objects_count;
> > +
> > +	cca_guest_att = attestation_alloc(&sdev->dev,
> > +					  &cca_guest_attestation_provider,
> > +					  &ctlv_attestation_cca_guest_family,
> > +					  struct cca_guest_attestation, att);
> > +	if (IS_ERR(cca_guest_att)) {
> > +		ret = PTR_ERR(cca_guest_att);
> > +		goto free_eventlog;
> > +	}
> > +
> > +	cca_guest_att->version = RSI_ABI_VERSION;
> > +	cca_guest_att->digest_size = digest_size;
> > +	cca_guest_att->max_token_size = max_token_size;
> > +	cca_guest_att->ccel_obj_idx = ccel_obj_idx;
> > +	cca_guest_att->ccel_eventlog = eventlog;
> > +	cca_guest_att->ccel_eventlog_size = eventlog_size;
> > +	INIT_WORK(&cca_guest_att->state_work, cca_guest_state_workfn);
> > +
> > +	ret = attestation_register(&cca_guest_att->att);
> > +	if (ret) {
> > +		attestation_put(&cca_guest_att->att);
> > +		goto free_eventlog;
> > +	}
> > +
> > +	dev_set_drvdata(&sdev->dev, cca_guest_att);
> > +
> > +	pr_info("CCA Realm Guest attestation ctlvdev is registered\n");
> > +
> > +	return 0;
> > +
> > +free_eventlog:
> > +	if (eventlog)
> > +		kvfree(eventlog);
> > +	return ret;
> > +}
> > +
> 
> 
> Could you make the above a helper that can be called from
> arm-cca-guest.ko instead of making it an SMCCC driver?
>

So IIUC, Do you want to move the abovce not under driver/attestation
but under driver/virt/coco/arm-cca-guest while keep one smccc device?

-- 
Sincerely,
Yeoreum Yun

