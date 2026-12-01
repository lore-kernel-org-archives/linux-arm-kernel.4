Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D6C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 12:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o5F+6MR4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2xCfiJS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YowJBRoOTbW/QKBVrm2auqOf8DuLdy9a/dMS1tOdQQM=; b=o5F+6MR4QlEcRpyzXUXgBwDvj7
	XBJpYQPdR0bgqz19ffErYNShzLGyolMDqc+LeXhIQJceSNuwPp19/nAEyGTozelrfkzDiP8j6cdUa
	ot3EVmxKbi8v8YDnzfgpzYZf8r5LvqwaIStBCpIf4hes3EadfrFyeTAPpMlB3mAqim1sPaDsXcnv7
	n6gCNR9/nq8gvHi2SgBEeF882YVW1LAr1TjaT2SEBS96vjo0tS+uS5pRLKWrTdiXmca/UEVEQ2Mlu
	HGLHcYzd9bsxt5aS95o8B5Y95srKDgoozFwkCU/GU0Zep4uLt24inlGhbiIDBd6xi/PUR4eAp+fGX
	N8b0Ra9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNBD-00000007oGM-1x85;
	Tue, 01 Dec 2026 12:41:56 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNBA-00000007oFT-32Gw
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 12:41:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E654F624C3;
	Tue,  1 Dec 2026 12:41:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAAB71F000C1;
	Tue,  1 Dec 2026 12:41:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796128911;
	bh=YowJBRoOTbW/QKBVrm2auqOf8DuLdy9a/dMS1tOdQQM=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=O2xCfiJSaYePY7RJEcYVKuDjrxA86oOHAiDzAE/Ax7bekU78GRjdQO3Eud/NbedNO
	 Uq9brAFB3i/M3xii6gQTqeNu//rOyK2k8lCkmEPeyvE7Vd+9qYl3Ltudl3jJB1+ms8
	 UfT3H3TsgmNrio0oqlTqJfVF7Ds3VfeBugOJPtuNsh0bPZn/noUPs80Xw9VaWXwWPn
	 FhxYPqcCL/4i8ouRVyvm27VvqCorKyko/gfWbZePOdKdeZOylFgOXLJ7HqBlPmnTar
	 6aNjBCmzeRYj8cgy/XYjMoqObANr05NeHBXEXSWyNprfFV5x9iawm+HhRhxfCdR7oF
	 VZNSCy6EEt4Gw==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Yeoreum Yun <yeoreum.yun@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-acpi@vger.kernel.org,
	acpica-devel@lists.linux.dev
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Suzuki Poulose <suzuki.poulose@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sami Mujawar <sami.mujawar@arm.com>, thuth@redhat.com,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
	Pawel Chmielewski <pawel.chmielewski@intel.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>, Len Brown <lenb@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Mark Brown <broonie@kernel.org>,
	Yeoreum Yun <yeoreum.yun@arm.com>
Subject: Re: [PATCH RFC v3 7/8] attestation: providers: introduce CCA Guest
 attestation provider
In-Reply-To: <20261127-arm_cca_mr-v3-7-df3230afce8f@arm.com>
References: <20261127-arm_cca_mr-v3-0-df3230afce8f@arm.com>
 <20261127-arm_cca_mr-v3-7-df3230afce8f@arm.com>
Date: Tue, 01 Dec 2026 18:11:39 +0530
Message-ID: <yq5abj755g1o.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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

Yeoreum Yun <yeoreum.yun@arm.com> writes:

> Introduce CCA Realm Guest attestation provider for retrieving:
>
>   - RIM, REM0-REM3 measurement registers.
>   - CCA attestation token
>   - CCEL event log
>
> used for CCA Realm Guest attestation.
>
> Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
> ---
>  drivers/attestation/Kconfig               |  10 +
>  drivers/attestation/Makefile              |   5 +
>  drivers/attestation/providers/cca_guest.c | 582 ++++++++++++++++++++++++++++++
>  3 files changed, 597 insertions(+)
>

 [ ... 507 lines skipped ... ] 

> +static int cca_guest_attest_drv_probe(struct arm_smccc_device *sdev)
> +{
> +	int ret, objects_count = 0;
> +	unsigned long lower, upper, digest_size;
> +	long max_token_size;
> +	void *eventlog;
> +	size_t eventlog_size;
> +	struct cca_guest_attestation *cca_guest_att;
> +	int ccel_obj_idx = 0;
> +
> +	ret = rsi_request_version(RSI_ABI_VERSION, &lower, &upper);
> +	if (ret)
> +		return ret;
> +
> +	ret = cca_guest_hash_init(&digest_size);
> +	if (ret)
> +		return ret;
> +
> +	max_token_size = cca_guest_get_max_token_size();
> +	if (max_token_size <= 0)
> +		return -EINVAL;
> +
> +	eventlog = cca_guest_ccel_init(&eventlog_size);
> +	if (IS_ERR(eventlog))
> +		return PTR_ERR(eventlog);
> +
> +	pr_info("CCA Realm guest RSI version %lu.%lu\n",
> +		RSI_ABI_VERSION_GET_MAJOR(RSI_ABI_VERSION),
> +		RSI_ABI_VERSION_GET_MINOR(RSI_ABI_VERSION));
> +	pr_info("Maximum Attestation token size: 0x%lx\n", max_token_size);
> +	pr_info("Eventlog Size: 0x%zx\n", eventlog_size);
> +
> +	cca_guest_attestation_evidence_objects[objects_count++].max_length = max_token_size;
> +
> +	if (eventlog && eventlog_size > 0) {
> +		ccel_obj_idx = objects_count;
> +		cca_guest_attestation_evidence_objects[objects_count++].max_length = eventlog_size;
> +	}
> +
> +	if (WARN_ON_ONCE(objects_count > ARRAY_SIZE(cca_guest_attestation_evidence_objects)))
> +		return -EINVAL;
> +
> +	cca_guest_attestation_evidence_caps.objects_count = objects_count;
> +
> +	cca_guest_att = attestation_alloc(&sdev->dev,
> +					  &cca_guest_attestation_provider,
> +					  &ctlv_attestation_cca_guest_family,
> +					  struct cca_guest_attestation, att);
> +	if (IS_ERR(cca_guest_att)) {
> +		ret = PTR_ERR(cca_guest_att);
> +		goto free_eventlog;
> +	}
> +
> +	cca_guest_att->version = RSI_ABI_VERSION;
> +	cca_guest_att->digest_size = digest_size;
> +	cca_guest_att->max_token_size = max_token_size;
> +	cca_guest_att->ccel_obj_idx = ccel_obj_idx;
> +	cca_guest_att->ccel_eventlog = eventlog;
> +	cca_guest_att->ccel_eventlog_size = eventlog_size;
> +	INIT_WORK(&cca_guest_att->state_work, cca_guest_state_workfn);
> +
> +	ret = attestation_register(&cca_guest_att->att);
> +	if (ret) {
> +		attestation_put(&cca_guest_att->att);
> +		goto free_eventlog;
> +	}
> +
> +	dev_set_drvdata(&sdev->dev, cca_guest_att);
> +
> +	pr_info("CCA Realm Guest attestation ctlvdev is registered\n");
> +
> +	return 0;
> +
> +free_eventlog:
> +	if (eventlog)
> +		kvfree(eventlog);
> +	return ret;
> +}
> +


Could you make the above a helper that can be called from
arm-cca-guest.ko instead of making it an SMCCC driver?

-aneesh

