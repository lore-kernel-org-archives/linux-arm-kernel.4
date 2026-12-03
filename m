Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 424D6606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 15:44:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MKOwzdLN;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=ZMyTc1JN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+qJv8HJLE8ms9J0FjZYkbDzUhM6Y8BmrcPrU7ohBsbU=; b=MKOwzdLNOzAS7TvnrzClMOyWCr
	SIx7pf75chpRdZiqjPOzWAp2xYg/iu9bcszeVPaNo3XZKMhkj5W4Z4pCReyIdJs7f0OFZ05bRc/mZ
	PQ6iZa9v4ovV1KKsAR6RsHfC+AWoA5j4UyFw83RiEW9s09igPS4Cr1ykQ+QLhKlG5W5qvwtyhPVLb
	ArKmptZ7GaOmzTaQuDJ2/3FDI/UW21Qz5VXIaPDjFhkiVkQL7BAh1TFWqpjMc3DUmepDG8fJwO8C8
	Re+4oBM5iE6MpbF3ZUjILEMED3zuBiu9LbJX5e+CEl/nuKVX2jULetQTCjVsbUYcnmNblMryV3KZ7
	A0AEyJTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8yr-0000000FBiI-3M2E;
	Thu, 03 Dec 2026 15:44:21 +0000
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8yo-0000000FBhV-2LF3
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:44:19 +0000
Received: by mail-dl1-x122c.google.com with SMTP id a92af1059eb24-1b59dfe466bso8348077c88.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 07:44:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796312658; x=1796917458; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+qJv8HJLE8ms9J0FjZYkbDzUhM6Y8BmrcPrU7ohBsbU=;
        b=ZMyTc1JNcsQeXZabUgIMm4chpS1+u3iuLsJV+p66rrEnyCJZjkli/+JjrStX1vf2cK
         b8Yq/GShIzNGspJ9kJJHZY3iHx1TY41yxZO3YnQ+/jl4Fjo1tXmi59SEFd8OwUY+0MX4
         kh4Z1eAYiP2Hl2T5BzjTAjnG9QVIExkxkcWbuMaOK8PLPS0FY039u5/8yyi7LR7ckWVB
         MAJ/uO9wQTmPaln69FLqVI42n2fr9knxtWNvH5qAXJx/4CqSr7wLSeqvZMi1nDt1of+k
         duX5Rs2tfgCA/W/WtQLfZxDWGHWjZMOFXfxGIovpKBUpyhOBw6MqNlEUgaQr9m3fkll8
         Xjvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312658; x=1796917458;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+qJv8HJLE8ms9J0FjZYkbDzUhM6Y8BmrcPrU7ohBsbU=;
        b=s3+vq03RmgWqdOfy7cigrg8y4n7PTpCbI0t6/fMQkpuHLvpdkCK8ZtobYjgZZjUxB1
         pOjO/S9dwp5fmBN2qTQ8AqfCXmVIBw1vY4QAehtfosof5oZ8tku1UC+ptCO22r5/vcim
         FcoP2nMcZLhBoHR4DUjLALoCKp2d6CWr6MPeAjL2S6LyL33mu4rhrcCxoVePgonBHyDQ
         2VCcvyZ/Q6U93YbNy/uTAlPfK+u66OgS0xt540rO9dxwh0r5E897UXcu7hDl7BG55lmY
         FNaj72/TGBtWvM57/Dxz0wciNbY3rLh7EYYpYSJy8S8GtblI7KO8a2sQJYFXZnWnc7k2
         WFaA==
X-Forwarded-Encrypted: i=1; AL+hErFDwRCsf1mOVlqGv6IjWv1safUPHco4XggaEjruRf3qpMcO/y5TL8hPrOzr1eNG8uU5QfsM2b58FxXQW3NkgViL@lists.infradead.org
X-Gm-Message-State: APuU4Z8Vnj/uR7zTN5PfiUIOShQ8CV1DleNj3YS0P9bGozb7XW2YRDSI
	uSOrsOmrcAHe+IhMWFGlvX6ukcirnRIrtAU7rPolBHDBUuliD1ZP06U57vNvD5meuKI=
X-Gm-Gg: AZFdTZdjjgAXya3yWmjnB2dYjJQ+DnwStn4PzJMPyBz5qv0KrVbKFtaSbzmI8IrMtkb
	/6FBlap8TBvfSpMoi6aKFZIIVjcfh1iLU+bnvlMh9zq2G7Ue97AtIMABOIonUevADYqCfceAo+i
	I2CVi/BbYRll11ALOUoC4vQXGDxVTRQUIVaxQDN+QnC0Nle9XQQQUfR5UJDzonjPQC3yJJ69gg2
	/jf6ga5z2ozkAFLoeydiwrnW3PTwCVzjmKr3n9cphILxMVZEyvu6rYv0lun/31+0KP3Y8NIsMcb
	Xo6AqWtBJrjkAvYlbquzi2ZRgnNL8GFYCljg6mt78WwldOJu7KAAdGbsQfjulcn8dW+Jk8+7tt/
	OiH4oKtvasQu/Rup/Z/Xkf0QdvKAmwFW2jPn8g6FGoKEmlMkp+eMCUydcRf33pib0NERrNO7RcC
	xJr6oVtbiwp6p7hoJ1E0yeFCkxvL+XfrviNyZ1W1cnJFb6yXd1CltKISURi0VEPqhi4zqncuSAt
	OeJaQ2+3bIVaHATpgNy/5F+PbQRfTrevU68qUZ5ROWp68QdOdvX+Cvoke9CoegKHiZcRKNWIKQi
	7PU=
X-Received: by 2002:a05:701a:c9ca:20b0:14a:8df8:56c5 with SMTP id a92af1059eb24-1b5568fbf33mr38213057c88.26.1796312657404;
        Thu, 03 Dec 2026 07:44:17 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567e2bd1sm100450288c88.3.2026.12.03.07.44.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:44:16 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZ8yl-00000006mBI-48wZ;
	Thu, 03 Dec 2026 11:44:15 -0400
Date: Thu, 3 Dec 2026 11:44:15 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Suzuki Poulose <suzuki.poulose@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sami Mujawar <sami.mujawar@arm.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>, GONG Ruiqi <gongruiqi1@huawei.com>,
	Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH RFC v2 2/6] firmware: arm_firme: introduce arm_firme
Message-ID: <20261203154415.GD1074888@ziepe.ca>
References: <20261127-firme_interface-v2-0-ab88b2d0b4e0@arm.com>
 <20261127-firme_interface-v2-2-ab88b2d0b4e0@arm.com>
 <20261202164941.0000329b@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202164941.0000329b@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_074418_594545_2FB895A8 
X-CRM114-Status: GOOD (  13.39  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 04:49:41PM -0800, Jonathan Cameron wrote:
> > +config ARM_FIRME
> > +	bool "Arm Firmware Interfaces for Realm Management Extension (FIRME)"
> > +	depends on ARM64 && HAVE_ARM_SMCCC_DISCOVERY
> > +	default n
> 
> Unless something else is forcing things, everything is default n so don't
> specify it.

It is a helper "library" it should be a hidden kconfig selected by the
actual FIRME using subsystem drivers, like attestation and TSM.

> Use the enum you have so we match them up directly
> 		[FIRME_ATTEST_SERVICE_ID] = { .dev_name = "arm-firme-attest" },

+1

> > +/*
> > + * FIRME version encoding
> > + */
> > +#define FIRME_MAJOR_VERSION_MASK	GENMASK(30, 16)
> > +#define FIRME_MINOR_VERSION_MASK	GENMASK(15, 0)
> > +#define FIRME_MAJOR_VERSION(x)		((u16)(FIELD_GET(FIRME_MAJOR_VERSION_MASK, (x))))
> > +#define FIRME_MINOR_VERSION(x)		((u16)(FIELD_GET(FIRME_MINOR_VERSION_MASK, (x))))
> > +#define FIRME_PACK_VERSION_INFO(major, minor)			\
> > +	(FIELD_PREP(FIRME_MAJOR_VERSION_MASK, (major)) |	\
> > +	 FIELD_PREP(FIRME_MINOR_VERSION_MASK, (minor)))
> 
> I'd just use FIELD_PREP / FIELD_GET inline. These sorts of macros
> often just obscure things.  Only introduce them if they save a lot of code.

+1

And if you do want further wrappers use a static inline function.

Jason

