Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8377E606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 18:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R28eKJBB;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=d+sCdIka
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GtBq0QKWnat71pdCw9+eFqUKKW16tJl3/JKfz5B//L8=; b=R28eKJBBZjo1mN3J2evNZo4tmR
	ja2eVaG78q7ICwoj6OWREZ1HPMit16gci//6VEYJW5I+g1PrlYJ7BB5lHby7AYSbaEJZ2wNeUFCdV
	u6xEr8ni5JihBlQ8eDbteiFhmxSoxoKHyOPBGhsRsEYyvg0dx2USAxp+dcSc5T3CzgUcRLpg6/cw2
	5YIsZJP1RQS9si0aslmbDaYeRxRjT/NuETTSYDGBTkGYot7ks3I3JD21z8VuDWlQI2N6dsQeCUaRP
	WViUa/f/J4Iw5cDWhZ2v2wcNlTOvGNntA7oCAURXQCBfNAFBdJt/9YKsPgQBCxyQaxsHSZkE2SCVg
	CzB0+9xQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZB9u-0000000FXiZ-2nhd;
	Thu, 03 Dec 2026 18:03:54 +0000
Received: from mail-dl1-x122b.google.com ([2607:f8b0:4864:20::122b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZB9q-0000000FXiC-1w0k
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 18:03:52 +0000
Received: by mail-dl1-x122b.google.com with SMTP id a92af1059eb24-1b59dfe466bso87950c88.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 10:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796321030; x=1796925830; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GtBq0QKWnat71pdCw9+eFqUKKW16tJl3/JKfz5B//L8=;
        b=d+sCdIkaZ7w/RGj5sqj9smODzgH2igr5DLMFxmD9sfkc6VvQ+TfSJaXWOA2nmdGrl7
         dKpuXpu+eIETmStdJugag2ZeNqPILtPpCUQPURo25WCwty6RNo8cEtmKz2omJ41SMTAI
         MSEvWgwgbDSw62BV5XNnStnz7seE9Y9RUpoGrIAojeXPoaEC2QYZUwueNQcxLYlNHK86
         Dd71Gt+kCfShEzlXUwHrH6aq60KlsRaX21vYQwrhrigk4LW1B3TxEO/QNf91sND0XcaJ
         0K0S+ky8DLWnMYjgIkidZEAKd4S+oKd045E+5zbYBHmoFjAlxYE3EjQvPL9+pN91Xgit
         DRoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321030; x=1796925830;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GtBq0QKWnat71pdCw9+eFqUKKW16tJl3/JKfz5B//L8=;
        b=T7UaqA3tadwWcrChjudAHKysVwc+3kE/sHVy/zJy/ygN+k8+FdLvvabZ62sN2l45Uf
         Q80V8GZPGApToEnnpBtvGpKEbgIRGBIbI2mbg7jtH6VOH6GSLzoMi4/gdN+ZxWvSBtKk
         H5C64DcN9qGbWqugUF8xPcG2UOH+dbOte+Gz93FC8JCMPBo2S5RGboUrPf0XzPQntbKT
         TA6WoE/hO2nfXRuJ+z52G565ydo8lIl5/CMg2wxGOeuIOg+4gq9TNcEyeCMcvzg2DTnw
         A30ZHnWIpy65+qOqUEelEI+auR3irNd58DcTUf8eOR3kdRfwwEivcSJdaA7/+1n33EIM
         8wGg==
X-Forwarded-Encrypted: i=1; AL+hErGzN43sbPM12ARuQX8l8PIUbjxujHdib1Ogep+84BE+pqB34CBCBSHP5azQUOutrZ1yycZ7q4NLeQdC0HhLtjgo@lists.infradead.org
X-Gm-Message-State: APuU4Z+40BXt3tHQSOuSNaO1cjK4HjJUpy4wEArocVRcDAmFuybgC4I1
	+BvCjh54ieXUHZljXuogtmhq6UsQd935ge518tKSgIf0BDwBbulQC0eziUZ/ijtO4fE=
X-Gm-Gg: AZFdTZfyUgZ8U6hAth9ZQxfOajXYuVq4OJimVP/rQonzSWENl9OiBEMEnOVuKNjG5EJ
	AnMLlaq8uYK0iyLIRYwez1yzPOYKm8EAngRV82I0rxrImD/f0XaTdLNPeMlNX3wJ9ZmZtyyIjmR
	0FIEwjdRHlc+q0HDgMrnxmBDjBIK3+9fMc2pjrJv8Xjn4X1bWNIYcyP5k+tkvyMKCB7UXQOZBiq
	I+FcbntvX1DZgfXrGfZlie1xj2X+e2wjROfKfdB71A1oIMhLM62mRLwaRs6oUeNaX+PLdzUHzP5
	OyELN9yGSpfqJrrD5ezlDxrPzeot/meY1Oq1XPDeviVtyWkAr9WSxyQyEWhcjIasCmzufzUHh7w
	8pC5q2oBaFDximuNR3JZUWo0CouyXX7Q8LpKF8szfFIMfgQtsiVHX8c+W4pB3at+LhHcvvBH7Ah
	6hl9a8IY9G0GyOxbJdx+NdNdrmt7rrShaOJV+LN2cq9B4vToFWPb4SJz3KmdTfA+PkGc5lV1rjo
	v6581ldggzlbHkw6KMLK/AjuMcH3RIpVvzuzQhJBvN0LjqeG2eG8kQgXtSKQ8Il
X-Received: by 2002:a05:7301:6083:b0:386:a01f:a36b with SMTP id 5a478bee46e88-386a01fa8d8mr56026407eec.35.1796321029540;
        Thu, 03 Dec 2026 10:03:49 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3874d3d20ccsm2044961eec.2.2026.12.03.10.03.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:03:49 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZB9n-000000072TX-3T0Q;
	Thu, 03 Dec 2026 14:03:47 -0400
Date: Thu, 3 Dec 2026 14:03:47 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Yeoreum Yun <yeoreum.yun@arm.com>
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Suzuki Poulose <suzuki.poulose@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sami Mujawar <sami.mujawar@arm.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>, GONG Ruiqi <gongruiqi1@huawei.com>,
	Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH RFC v2 0/6] firmware: arm_firme: introduce FIRME support
 for host attestation
Message-ID: <20261203180347.GG1074888@ziepe.ca>
References: <20261127-firme_interface-v2-0-ab88b2d0b4e0@arm.com>
 <20261202141657.000002ba@oss.qualcomm.com>
 <20261203154132.GC1074888@ziepe.ca>
 <axGeN1E1N0IpthrK@e129823.arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axGeN1E1N0IpthrK@e129823.arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_100350_801115_0E70BBF2 
X-CRM114-Status: GOOD (  21.97  )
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

On Thu, Dec 03, 2026 at 04:52:07PM +0000, Yeoreum Yun wrote:
> On Thu, Dec 03, 2026 at 11:41:32AM -0400, Jason Gunthorpe wrote:
> > On Wed, Dec 02, 2026 at 02:16:57PM -0800, Jonathan Cameron wrote:
> > > 
> > > > This RFC patch series introduces the arm_firme, which provides
> > > > the common APIs used to firme service driver implementation.
> > > > each firme service driver would be implmented based on the smccc-bus
> > > > with common APIs and add firme attestation provider with smccc driver.
> > > 
> > > Hi Yeoreum,
> > > 
> > > For an RFC I like to see something that tells me why you don't consider
> > > it ready to merge.  Is it spec isn't finalized, or your have questions?
> > 
> > I though the spec was still alpha? I know we are still having
> > conversations about what should be written in it..
> 
> Yes spec is still 1.0 alpha 4, But I think it wouldn't prevent this
> series from being merged?

Given ARM doesn't put any decent way to negotiate ABIs, it cannot be
merged until ARM commits that the ABI is stable.

Even beta without that commitment is not enough to merge it.

Jason

