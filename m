Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D98606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 08:56:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vtjVw3Di;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=bGCI98pd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EDy1ZvAN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZxeqF8wTEhbidbuxT4Bp5hfqlGMhZh9UjIstQAaS7Rw=; b=vtjVw3DiX44XAD
	AC2lKq7ern7uYOUCIBCvuEeoIuzMh04M2pFrct4+9R8KecCgLwSZtnnD7rJ0PH9RnmLgiafR0Eos5
	UAzlhV5JuFAO2r8kI9zgl2DNlF50X+yZc0UujagkvJqz3qD/ZVdQe7Q/zgG9kjapJizv4yOsq7qN4
	tuhNZCPxkqS5jc6Rl0Acfdkm/o5E3U8DKYbgBpdZMKOvTxtBnS5DvJxEkHdWZDkTI9MESJUKe1VSw
	233LZmcKvjpWtWNv4wZqNjhypfZV0uALLc9qz+LTHC2XeGmM+fiiVN03PhEDkdNEAwRW4YGPW0f1P
	fcPaZt3wUw4Qc2OeNv5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTkp-00000001hgc-1R1M;
	Fri, 18 Dec 2026 08:55:55 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTke-00000001hfE-3Aog
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 18 Dec 2026 08:55:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=ZxeqF8wTEhbidbuxT4Bp5hfqlGMhZh9UjIstQAaS7Rw=; b=bGCI98pdwaBPSiEI/afYr7H2cj
	a5+a56VuWRog/Mb6MZb81pMSVZfd91ARrgexB1394cfnTrMj6kZt9FcNMPkN+5P3fVhDu2Rr+/Cpb
	IA6V0mzu6BtRTSAGgEnI3zYtapI48RFtFDNoxWbiP8k/AcmN4Ynogl4vD/LUthu2TafVVYvbraxQm
	zZ2sMu9/QxVTL4E0r6BJoM/K5m+xrTi7mp1QfAoELM2+hI3NLg4XNM6xarO+fjH5lw7bW47/eK/pg
	jA6D+WBFx2uYmDqQSCL9mbh2oBtodY0OZbt4IARj85AjtacBcdsqbTm49plXpVcP5y3d1d1DlseTl
	qpr4fz+g==;
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTkb-00000008MKx-446P
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 08:55:43 +0000
Received: by mail-pl1-x633.google.com with SMTP id d9443c01a7336-2f52b18e736so11504775ad.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 00:55:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797584139; x=1798188939; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZxeqF8wTEhbidbuxT4Bp5hfqlGMhZh9UjIstQAaS7Rw=;
        b=EDy1ZvANZLGjjtd3F+LvKGNfz/n7Sj9dXcc7JHE8YxAOm5cj1LDUloBes8tM6sCV0d
         eTpb2eL1IRcpqcQCt6mR/OBCoOtMzU7Esc9w6/6mGPeWaLPq3iRR5ec2bDNzOo1fq/di
         R2tUdM1R4LenSJq+DWcMegkGe/diZSA30WjM0767Mc5qKm7g33erZTBoBBSvyfNkLqPl
         GuimgMMhWx2WR8IHD197VgMlywVn3LgvZCb/QySoe1cNgK+02unbA38EbFjlENbXqCco
         Sje0ADclibIGF+pvo+QIl2oQgz2RzfUvIpPQTjSeZr4sk0ZkfAGKxf/CHkqAW3/vx7ZO
         lUDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584139; x=1798188939;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZxeqF8wTEhbidbuxT4Bp5hfqlGMhZh9UjIstQAaS7Rw=;
        b=B9jJTboogszgoWj/nY9xNjK4riCFv5dTdBqqKCUlMdk7fZRU3gP3KY7BPmO7JPasiZ
         12t6bRDpKIX7E+vwGmUb+EL8qMqQfyphheZJLF+elU/+0dY+NjV9wdt57ypJqYlyZ/R5
         ndSTDsadKcB6SekzXEetIMF93aj5iAR0Ht3wOXeyfe2gv/Vg2B+BQlzasjKotO+CBpum
         Vs+MDY2703PDZkakLBV/kWMNpm6FNgDHaqpua7U10jkWfowrQo31l0VTOF2SdDgT3jA+
         4lXDlg8lkZaGopHBNNgRd1HW0l3xNE42LVjRfYKLYWWOCEJQt+3sqsGaUDUezwPwPduX
         glkQ==
X-Forwarded-Encrypted: i=1; AL+hErHOx1sMaN5eZrVHp9eFL8tpNK4lC4ZwlwvRMR2p6BbLLq0yojhNrsmj0hweigrWAR10ZHYw7UC94D5fyzTZucFN@lists.infradead.org
X-Gm-Message-State: AB4q+uE7OPRoMLsdFvZTYP7clLK4pFnYWaMKiM8cN/96lvPMRdBD9I36
	iWWD8Lo6pzexjSJEYoJQGtu3Ks0FF7+Tj1ZGh8Fet8DkX1OoclwEqT08
X-Gm-Gg: AZFdTZfq6zVqK/leayZLFX9H9lM2LWMWkj89GWlsvcb+Ib69B0CpAhCGlaQJmQl7G9/
	esErJ4VpRIET6NBL6haGKb+kszqVzaSZ9U/rBxRlfWpMVfxj+10BuXijqrbSf62Uwa756SWIQ3I
	nJrfiq1ZUubrzBXfs1okzujORTwgELXxa/dgb3lMX+/9z+lDXC2+Epnt36aPPA+Vc9u8KGN834h
	a6JgLr4YOXa368kuw1fRSS7SqvD6vrb/8cpCqfjQMUcwhF17gture8afPV/oTw3L48lP32rWSBd
	gitJ3Brybb2iSk45NPACZwatK/aMFqCGkCGFNIYxYvDqhOBZstRbvLwe8THty6Povsv/o9beyKO
	pjO0g9DGPCMbD/++EoLlTrIdfEKBp5L68I0Hvy9pcmILcz2SBB3/tLfEs3LuPgZmYvnImQeEdvj
	YkK5ZTLMn5R5iijccmDvZf/KDwS1mckpMswLsTfuri78sVuLKhUJPTL5vSOwPsgnY04C9oBKIey
	OknAQwF195/dVm3UDtvxfh5RGZY+GcCt2nnl2bL3H0De07VE9Iqh4kjfUwJfzQQATngKMZZAx3L
	mu5pD+2MCRO889P25XEhAIrRNO08YrHcWlHtOFiDVcjrmoGrtQsAqYff/zobrppzkZeJ8rHlPPR
	c
X-Received: by 2002:a17:902:e88e:b0:2f5:45cf:a38c with SMTP id d9443c01a7336-2f548cc7d92mr45776945ad.42.1797584139171;
        Fri, 18 Dec 2026 00:55:39 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc9effsm92443955ad.67.2026.12.18.00.55.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:55:38 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>,
	Ben Horgan <ben.horgan@arm.com>
Cc: Ping Li <leeonion.muyu@gmail.com>,
	James Morse <james.morse@arm.com>,
	Reinette Chatre <reinette.chatre@intel.com>,
	Fenghua Yu <fenghuay@nvidia.com>,
	Gavin Shan <gshan@redhat.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 2/2] arm_mpam: Save and restore the MSC state across system sleep
Date: Fri, 18 Dec 2026 16:55:34 +0800
Message-Id: <20261218085534.3024647-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261126125607.2304487-3-ruanjinjie@huawei.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_085541_933234_3564744B 
X-CRM114-Status: GOOD (  14.22  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jinjie, Hi Ben,

On 26/11/2026 20:56, Jinjie Ruan wrote:
> Save the state from the driver's system sleep callbacks, which run
> while the MSC is still accessible, and restore it from the matching
> resume callbacks; hibernation runs the same pair. The cpuhp
> callbacks leave a suspended MSC alone, so the saved monitor state is
> not overwritten by a second save as the secondary CPUs go offline.

This covers exactly the case I described: the MSCs accessible from the
boot CPU cannot rely on the cpuhp callbacks to save and restore their
state across system sleep. Using the PM callbacks, together with the
pm_suspended checks to avoid the second cpuhp save/restore, looks good
to me.

The handling of monitor reads and configuration writes during system
sleep also looks appropriate. From code review, I have no objections
and the series fits my use case, so there is no need for a separate
series from me.

I don't have a suitable environment for board-level suspend/resume
testing in the near term. Once I have one, I'd be happy to run
suspend/resume stress tests and check both configuration enforcement
and monitor continuity.

Thanks for the patches, and Ben for pointing me at them.

Thanks,
Ping

