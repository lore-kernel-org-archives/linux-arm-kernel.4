Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1EE1606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 03:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UciZvOaG;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rtSoTMdv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=re1+8k/w9c2T1TdWo40Ug0rwCa909iLW5ZWDCO/rEyw=; b=UciZvOaGU38k0MNeATWdZTECGT
	t0dBLGfUWbIU0pTURB25CPFG9Xkh8l+bSGclnec1cblx22ZCKaNtYkPS6t+vHgun0uL7bwtUUaoJF
	5IlFURZOMl7YWRJjC9GPpGD5E+V6XlsEHKviHmefsBiVhM+KO9Dg9BMbF2jbiHVeyaM4nwvMpgnu0
	XbKCZtwWflpXsL/Ic0zyNV1LWAN2ZS3U0zpdAQNauvSiSSeoJM1Bvh8G2qLLBaNyj36UYWNO+Nw1/
	jHWTJzVUjvBn79W8UjE6eAqIoCJInPzyQZZksEiOlmHfEdNgh8hIUGrSnU8DfqSW8BAt+h9YtqAmY
	lUbRbPpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJzr-0000000GX6d-1UOF;
	Fri, 04 Dec 2026 03:30:07 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJzp-0000000GX61-2fpo
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 03:30:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4F8E8432B6;
	Fri,  4 Dec 2026 03:30:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A02281F000CE;
	Fri,  4 Dec 2026 03:30:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796355003;
	bh=re1+8k/w9c2T1TdWo40Ug0rwCa909iLW5ZWDCO/rEyw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=rtSoTMdvqAhYk7ha1NCLLiG81CIOvA+WtdL5/T2E+u7mxmW/uI90SpIFYW5qbJR1v
	 W27e8lquMce/ciepw3ApEcobxLwQQMlKZOC08RVNMsDg8Ox1sqIdDwF0SkZQ8op7Yh
	 22rK9tulH5O1CBjaLy+2LdFppJUo5dsGuXgTGmgE=
Date: Thu, 3 Dec 2026 22:12:00 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: Frank Li <Frank.Li@nxp.com>, Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Peter Griffin <peter.griffin@linaro.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Tejas Narendra Joglekar <Tejas.Joglekar@synopsys.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>,
	"linux-samsung-soc@vger.kernel.org" <linux-samsung-soc@vger.kernel.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	=?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Neal Gompa <neal@gompa.dev>,
	"asahi@lists.linux.dev" <asahi@lists.linux.dev>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>,
	Fabio Estevam <festevam@gmail.com>
Subject: Re: [PATCH 0/3] usb: dwc3: Let glue drivers override all dwc3
 properties
Message-ID: <2026120339-urology-thaw-c27f@gregkh>
References: <cover.1795559405.git.Thinh.Nguyen@synopsys.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1795559405.git.Thinh.Nguyen@synopsys.com>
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
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 10:59:13PM +0000, Thinh Nguyen wrote:
> struct dwc3_properties duplicates fields of struct dwc3, and glue
> drivers can only set two of them. Define it from struct dwc3 with
> struct_group_tagged() and replace the properties value in struct
> dwc3_probe_data with a fixup_properties() hook. The hook runs after the
> DT properties are read, so glue drivers can set properties that DT does
> not provide, or override DT values.
> 
> I used AI tools to help review the code and polish the commit messages.
> 
> 
> Thinh Nguyen (3):
>   usb: dwc3: Group glue-overridable properties in struct dwc3
>   usb: dwc3: Move sysdev selection and clamp out of dwc3_get_properties()
>   usb: dwc3: Allow glue drivers to override all dwc3_properties

No longer applies to my usb-testing tree, can you rebase and resend?

thanks,

greg k-h

