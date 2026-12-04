Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7265C606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 20:16:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mtU2Dl2B;
	dkim=pass (2048-bit key, unprotected) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=Kj/U+fql
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=d/6vXK28oiVhQ3uR+mE+kvGa0LuE1mQB4oc18a8DVsg=; b=mtU2Dl2BpSqMq4f6A7L6W+l9G4
	Q4f3uqF+k187GCj1IExiBYQCe1uTFp7SEK/bhpK8WIjXf77RVHVy/t1jhbgCvcSjkb2FCZt79hGW3
	d2KnUSEw+qagHVWUsuIRrC08AY7107JI0cI5Jy0W9Y4/PM9oaM8/bM5l7tBpubYKon7NOs82FzRr/
	uO9P73+uKlSfLq+gJWdkEDcJW8z/4v9gwsUsRyMVudJUxkVH5+Qy9sFecH8dwXLL169+2jNfNI7vF
	ha8JDbqagnjY+mr/i2VGELeFK4qxbR0/cuM64Y3Fwjm0muPANmqFe0K6Zl1O7/d08TlirZHc7zF4m
	c3f4SmCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWrn-00000001268-28yl;
	Fri, 04 Dec 2026 17:14:39 +0000
Received: from mail-lf1-x132.google.com ([2a00:1450:4864:20::132])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWrj-000000011ya-0RG0
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 17:14:38 +0000
Received: by mail-lf1-x132.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so1242755e87.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 09:14:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796404472; x=1797009272; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d/6vXK28oiVhQ3uR+mE+kvGa0LuE1mQB4oc18a8DVsg=;
        b=Kj/U+fqlTo5QkMUvUl1n3TGz+t4NP1yPXzEpBsE5puUNegxULjSYrFYgS0bX9QOste
         pHJxygE4MpRChCuUOG1P2DuXtyj+38dIn+ySxWyyvieKT6Gus2e0zCeYp+5/Rm7NmxKU
         uRB2FYDmCT1A9SL23pHLlJrxggbDTO5M2Q/2DpEzipIZk5oLvFHlvOsSxN62UrnLfuZP
         z5btu2XdFi7adsjjPerYQXuTmkkN8pkgV8SfRNfTkji55Qt/4vNNOfEPzsPUecDLitQJ
         6zuvYkchLZ09vNrmfr0hrkhN+7eZ/lgCzAJ7HvqsNoKtlKAlrp1CQkCKnJ6TXvmwXbh9
         v1NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796404472; x=1797009272;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d/6vXK28oiVhQ3uR+mE+kvGa0LuE1mQB4oc18a8DVsg=;
        b=qSLlGqBI/kjWrviSu7u7cGFPLWyQjIpXUltzGtVKUcLc5Cca0gtAF0eZW2xzcG2CGc
         UQbM0yRzMtLa7BJA0n7rOHR4NmQCUw+Pln7zaxZMYWHI5of796d78LDKDJhOBa6WkQd5
         p2R6eGrm+r+coQRuqe61lu0wnao2bFL05yPMjmnvXN4oFkbYPPxtp6qpq1wik7pO9Yjn
         4+3DVInP7q4VvMhyDLrOW6aFws/Wo84uA92PPmhGM4196YgGdoAOVG/7Ita6OJTki70U
         dvT9IcsZzwOg53Y5O6KxvO2t9GE/qHK8XRT9c+ur1xNO/+4PpErVpYn44NpK5VWXzZUE
         Y9sw==
X-Forwarded-Encrypted: i=1; AL+hErFrmeIUyRajjdCZKcUCDD1YhuAWdkkQ63PSWAysTFF2eba+RCiB7gLSgccStNDzf42ygLDIFK63Z+8EJOBzfsZC@lists.infradead.org
X-Gm-Message-State: APuU4Z/iLEFW8qFPN154XRSdDRz12yS04L7tTadzw46vGldn2pQ11Kg8
	CjEwHIahdGknQU/hmAdfNKiHcXwRg9hhrzn4gzGTAUZwB6d1J1FGeC9FaxNe0j7pEQU=
X-Gm-Gg: AZFdTZcyKxkfTTtjcW1CvYgJm+KCVbRbVlH9r8ubIv0B/abQt5NmJ78n20Iwurei/2i
	nJ8VdN7tEj9jD55Ip/0nnFx7U6oFD/jn0sIXfbxZiBBERV4AZeBFRgK6m6DVXDCc6qaHcHarmvc
	8R3T7mK3KF1yon+5xPfXE/cgj5uBkBCJETGsyNta6Ob3Sr29hGWNswcErqqDWAD5+59yMqRyYp1
	7Q6ClWFTRx3lVeKeLz08a539BDimxR3VzpDurRijhV36uMPoch0a/K/Yf7Vlw7MJMv0i8cdWs/b
	b0MNAYKrtEgghD4IetCkwOae+ZDPHmFE5zmq4YJpi8ZK78EyeNN3HlTmIYGZHtExoHbPjVXkmGL
	FWeKTjaKlLu6te3QjXFEBBU/BW+e2n3UCIXbQdmSYZv5W5Hrh7srRoKKZT2irmFCahJTkEpij3i
	uuou5/MyWKR7Qy9BLN/i08hAopT84a/UL0Tc8YiOmwXvUm+ahxtAO91GOgJg5wgevNe7phm1W4R
	pWAj4f6/xAHtNHGwF680VhB704nwM9I0a9r2pMMU2prPMFbMA/ZfHan20wW2JATYSNh2mcw4UD3
	IL9ZZYg+1CoiHQcKG1H2b2b+rgywQzXcL4heiD0=
X-Received: by 2002:a05:6512:1048:b0:5c1:4ef7:d9d with SMTP id 2adb3069b0e04-5c3861f5f0amr599644e87.53.1796404471835;
        Fri, 04 Dec 2026 09:14:31 -0800 (PST)
Received: from localhost ([140.209.217.212])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a8947fsm769923e87.55.2026.12.04.09.14.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:14:31 -0800 (PST)
Date: Fri, 4 Dec 2026 18:14:26 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Yeoreum Yun <yeoreum.yun@arm.com>
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Suzuki Poulose <suzuki.poulose@arm.com>, Steven Price <steven.price@arm.com>, 
	Sami Mujawar <sami.mujawar@arm.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
	GONG Ruiqi <gongruiqi1@huawei.com>, Jason Gunthorpe <jgg@ziepe.ca>, Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH RFC v2 0/6] firmware: arm_firme: introduce FIRME support
 for host attestation
Message-ID: <axL0blLOaEtoika5@FV6GYCPJ69>
References: <20261127-firme_interface-v2-0-ab88b2d0b4e0@arm.com>
 <20261202141657.000002ba@oss.qualcomm.com>
 <axGd1rT5M64jXE0M@e129823.arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axGd1rT5M64jXE0M@e129823.arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_091435_825473_57675AC9 
X-CRM114-Status: GOOD (  24.62  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thu, Dec 03, 2026 at 05:50:30PM +0100, yeoreum.yun@arm.com wrote:
>Hi Jonathan
>
>> 
>> > This RFC patch series introduces the arm_firme, which provides
>> > the common APIs used to firme service driver implementation.
>> > each firme service driver would be implmented based on the smccc-bus
>> > with common APIs and add firme attestation provider with smccc driver.
>> 
>> Hi Yeoreum,
>> 
>> For an RFC I like to see something that tells me why you don't consider
>> it ready to merge.  Is it spec isn't finalized, or your have questions?
>> 
>> If questions I would expect to either see them here, or a statement that
>> they are in 'patch X'.
>> 
>> If you are just being nervous about reception hence RFC then don't be!
>> Lots of series evolve a lot after the author first posts them - that's
>> the normal process, but it isn't what RFC is meant for.
>> 
>> Thanks,
>
>This is because of attestation platform from Jiri isn't yet merged.

Right. FYI, I'm not aiming at this release cycle. Will send RFCv3 of my
stuff next week. Then I would like to get v1/X merged early during
the next cycle.


>Though spec is currently 1.0-alp-v4, It's ready to merge.
>
>Thanks.
>
>> 
>> > 
>> > This patch based on arm64/for-next/smccc-bus and attestation branch [1-3].
>> > 
>> > To: linux-kernel@vger.kernel.org
>> > To: linux-arm-kernel@lists.infradead.org
>> > Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>
>> > Cc: Catalin Marinas <catalin.marinas@arm.com>
>> > Cc: Suzuki Poulose <suzuki.poulose@arm.com>
>> > Cc: Steven Price <steven.price@arm.com>
>> > Cc: Sami Mujawar <sami.mujawar@arm.com>
>> > Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
>> > Cc: Jiri Pirko <jiri@resnulli.us>
>> > Cc: GONG Ruiqi <gongruiqi1@huawei.com>
>> > Cc: Jason Gunthorpe <jgg@ziepe.ca>
>> > Cc: Mark Brown <broonie@kernel.org>
>> > 
>> > Link: [0] https://support.arm.com/documentation/den0149/latest
>> > Link: [1] https://github.com/jpirko/linux_mlxsw/tree/wip_attestation_all_2
>> > Link: [2] https://lore.kernel.org/all/20261113155515.2510194-1-jiri@resnulli.us/
>> > Link: [3] https://lore.kernel.org/all/20261113160838.2512652-1-jiri@resnulli.us/
>> > ---
>> > Changes in RFCv2:
>> > - rebase on the attestation infrastructure.
>> > - librarise arm_firme.c from firme driver.
>> > - add firme attestation provider.
>> > - Link to RFCv1: https://lore.kernel.org/r/20261019-firme_interface-v1-0-27895c9cebaa@arm.com
>> > 
>> > ---
>> > Yeoreum Yun (6):
>> >       firmware: arm-smccc: introduce match function
>> >       firmware: arm_firme: introduce arm_firme
>> >       Documentation/ctlv: introduce ctlv-attestation-firme family
>> >       ctlv: add auto-generated files for ctlv-attestation-firme
>> >       attestation: providers: introduce FIRME attestation provider
>> >       selftest: attestation: add firme_attestation_test selftest
>> > 
>> >  Documentation/ctlv/abi/ctlv-attestation-firme.yaml |   19 +
>> >  Documentation/ctlv/abi/families.registry.yaml      |    1 +
>> >  Documentation/ctlv/families.yaml                   |    1 +
>> >  Documentation/ctlv/generated-files.yaml            |   11 +
>> >  .../ctlv/specs/ctlv-attestation-firme.yaml         |   20 +
>> >  drivers/attestation/Kconfig                        |    9 +
>> >  drivers/attestation/Makefile                       |    5 +
>> >  .../generated/ctlv_attestation_firme_gen.c         |   64 +
>> >  .../generated/ctlv_attestation_firme_gen.h         |   40 +
>> >  drivers/attestation/providers/firme.c              |  292 ++++
>> >  drivers/firmware/Kconfig                           |   36 +
>> >  drivers/firmware/Makefile                          |    1 +
>> >  drivers/firmware/arm_firme.c                       |  275 ++++
>> >  drivers/firmware/smccc/bus.c                       |   24 +-
>> >  drivers/firmware/smccc/smccc.c                     |    3 +-
>> >  include/linux/arm-smccc-bus.h                      |    5 +-
>> >  include/linux/arm-smccc.h                          |    1 +
>> >  include/linux/arm_firme.h                          |  261 ++++
>> >  include/uapi/ctlv/ctlv_attestation_firme_gen.h     |   34 +
>> >  include/uapi/ctlv/ctlv_families_gen.h              |    1 +
>> >  tools/testing/selftests/attestation/.gitignore     |    1 +
>> >  tools/testing/selftests/attestation/Makefile       |   10 +-
>> >  .../attestation/ctlv_attestation_firme_user_gen.c  | 1547 ++++++++++++++++++++
>> >  .../attestation/ctlv_attestation_firme_user_gen.h  |   47 +
>> >  .../selftests/attestation/firme_attestation_test.c |  232 +++
>> >  25 files changed, 2928 insertions(+), 12 deletions(-)
>> > ---
>> > base-commit: 7ff5e548abbc2312431d4eea9ad283347963a6e2
>> > change-id: 20260729-firme_interface-75616c45a203
>> > 
>> > Best regards,
>> 
>
>-- 
>Sincerely,
>Yeoreum Yun

