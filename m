Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82BE7606A686
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 13:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mNnUiB1p;
	dkim=pass (2048-bit key, unprotected) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=KRjtoyI6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TCep6vRdhBauonk+acS32ihYZ53/qIj5yx2NKBJ3WQY=; b=mNnUiB1pf0sc8cp5z16F3KipLt
	40TqUCuctAud3S4PX7duHytmeNwBrbWb9mQ5cnJgWBEiDOquZANFh0ko5GPu0NW2SCmhgcF75ZuTz
	LDsF5bScCQ6rIgIcP4IMdtkEwdzzzpBdWNpDF3XChbix+OBrAt2fDRibXoUnURBwj7poSsJ875kEL
	Zl1Q/pf13IJy8GiKYB8hejO0pRsKzz2G/xOO8ztXUrgQUKepaKbZRaLdDDezL4iv5AccKgnT40z+D
	KXP1cyFMX1+l4ynXDVwL5+JppSHlcPAu9LwfnGQ4ffLXnU6NutpIk2tXI5XdMHRnK6KccmzmTMssi
	ylS0aHIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRPq-000000009C0-2h7f;
	Fri, 04 Dec 2026 11:25:26 +0000
Received: from esa7.hc1455-7.c3s2.iphmx.com ([139.138.61.252])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRPg-000000009AA-1wOh
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 11:25:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1796383516; x=1827919516;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=n413w2omktDViKeuzwtx1oPXZgW4DN8U8VXQvt4xBkg=;
  b=KRjtoyI6n4EJImsW94RSV2QsX/6Gu9fpB3k1YcQJ4qvOUY6nwYVUQSE/
   TccuueEjnAwG/grE4229AkRARHQ21VkoQPJ3/MzcJv5yudAiCjA4UHwpQ
   2Q+Xo+M72zI96hNNUiH1pTn51moaB7oH08VfwdEWqhNmesycf8AiAjGpz
   z/Vh9vzMa7nG5XB6u+vJRwqnBcbvWJQddWVSCFxyzaoy98yGsLJgeJf17
   LPW2kXDZkZBdweAc1j9oNivc6OazKxjKS70AbA/a3Jf3Xnupcbl6FBK/B
   lOqtTt7+6BCp531vWjX26ZqiBnOqZXbDRkom0GaBGqr2uQCTPXTQYxbL+
   A==;
X-CSE-ConnectionGUID: psqPkQQ4SXiNd2+yL5fDqg==
X-CSE-MsgGUID: NAylBIj2Q7CCuTb9HyGKtg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="243140637"
X-IronPort-AV: E=Sophos;i="6.29,78,1794841200"; 
   d="scan'208";a="243140637"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa7.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 20:25:13 +0900
Received: from az2uksmgm1.o.css.fujitsu.com (unknown [10.151.22.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id 019371002810
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 11:25:14 +0000 (UTC)
Received: from az2uksmom1.o.css.fujitsu.com (unknown [10.151.22.202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm1.o.css.fujitsu.com (Postfix) with ESMTPS id B5F5E8D82AE
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 11:25:13 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.40.253])
	by az2uksmom1.o.css.fujitsu.com (Postfix) with SMTP id 4DA6D1800656;
	Fri,  4 Dec 2026 11:25:08 +0000 (UTC)
Date: Fri, 4 Dec 2026 20:25:05 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Steven Price <steven.price@arm.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, catalin.marinas@arm.com, 
	will@kernel.org, sudeep.holla@arm.com, maz@kernel.org, aneesh.kumar@kernel.org, 
	gshan@redhat.com, jonathan.cameron@oss.qualcomm.com, kvmarm@lists.linux.dev, 
	oupton@kernel.org, linux-coco@lists.linux.dev, alpergun@google.com, 
	sdonthineni@nvidia.com, lpieralisi@kernel.org
Subject: Re: [PATCH 1/1] firmware: arm_rmm: Delay RMM activation
Message-ID: <axKhzXOwZKl_hnwM@FCCLS0092175.localdomain>
References: <20261203190500.429721-1-suzuki.poulose@arm.com>
 <20261203190500.429721-2-suzuki.poulose@arm.com>
 <9894b893-3911-4cb3-9ff5-3bcecca020ab@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <9894b893-3911-4cb3-9ff5-3bcecca020ab@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_032523_770894_298BB536 
X-CRM114-Status: GOOD (  31.96  )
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/04 09:57, Steven Price wrote:
> On 03/12/2026 19:05, Suzuki K Poulose wrote:
> > Right now, we configure and activate the RMM at boot. This is not ideal
> > if there are no users for it (e.g, KVM is not enabled in CCA mode with
> > kvm-arm.mode=rmm). This disables useful features, like kexec reboot and
> > hibernation. Delay the RMM activation and leave it to a user (KVM or
> > PCI TSM which may use RMM as the TSM for IDE setup). Use an rmm_mutex
> > to serialize the activation requests.
> > 
> > Suggested-by: Catalin Marinas <catalin.marinas@arm.com>
> > Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> > ---
> >  drivers/firmware/arm_rmm/rmi.c | 68 ++++++++++++++++++++++++++--------
> >  include/linux/arm-rmi-cmds.h   |  1 +
> >  2 files changed, 54 insertions(+), 15 deletions(-)
> > 
> > diff --git a/drivers/firmware/arm_rmm/rmi.c b/drivers/firmware/arm_rmm/rmi.c
> > index 77255a90e0a6..8e53d4ff9ade 100644
> > --- a/drivers/firmware/arm_rmm/rmi.c
> > +++ b/drivers/firmware/arm_rmm/rmi.c
> > @@ -15,9 +15,12 @@
> >  
> >  /* RMM v2.0 defines RmiFeatureRegister0 to RmiFeatureRegister4. */
> >  static unsigned long rmi_feat_reg_cache[5] __ro_after_init;
> > +static bool rmm_ready_for_activation;
> >  static bool arm64_rmm_active;
> >  static bool arm64_rmi_is_available;
> >  
> > +static DEFINE_MUTEX(rmm_mutex);
> > +
> >  /* is_rmm_active: Returns if the RMM is ACTIVE */
> >  bool is_rmm_active(void)
> >  {
> > @@ -804,7 +807,7 @@ static int rmi_rmm_config_set(unsigned long cfg_ptr)
> >  	return regs.a0;
> >  }
> >  
> > -static int rmi_configure(void)
> > +static int __init rmi_configure(void)
> >  {
> >  	unsigned long granule_feature;
> >  	unsigned long granule_size;
> > @@ -1081,23 +1084,10 @@ static int rmi_init_memory(void)
> >  	return register_memory_notifier(&rmi_memory_nb);
> >  }
> >  
> > -static int __init arm64_init_rmi(void)
> > +static int rmm_do_activate(void)
> >  {
> >  	int ret;
> >  
> > -	/* If we can't agree on the RMI ABI version, don't proceed further */
> > -	ret = rmi_check_version();
> > -	if (ret)
> > -		return ret;
> > -
> > -	ret = rmi_read_features();
> > -	if (ret)
> > -		return ret;
> > -
> > -	ret = rmi_configure();
> > -	if (ret)
> > -		return ret;
> > -
> >  	/* Activate the RMM */
> >  	struct rmi_sro_state *sro __free(kfree) = kmalloc_obj(*sro);
> >  	if (!sro)
> > @@ -1123,6 +1113,54 @@ static int __init arm64_init_rmi(void)
> >  	/* Mark the RMM is usable */
> >  	WRITE_ONCE(arm64_rmi_is_available, true);
> >  	pr_info("RMI configured\n");
> > +	return 0;
> > +}
> > +
> > +
> > +/*
> > + * rmm_activate - Activate the RMM if it is usable.
> > + *
> > + * Returns 0 on success. i.e., when the RMM has been activated (or is already
> > + * ACTIVE).
> > + */
> > +int rmm_activate(void)
> > +{
> > +	int ret;
> > +
> > +	guard(mutex)(&rmm_mutex);
> > +
> > +	if (!READ_ONCE(rmm_ready_for_activation))
> > +		return -ENXIO;
> > +	if (READ_ONCE(arm64_rmi_is_available))
> > +		return 0;
> > +	if (READ_ONCE(arm64_rmm_active))
> > +		return -ENXIO;
> 
> Since we've now got the rmm_mutex, why do we need these READ_ONCE() calls?
> 
>  * rmm_ready_for_activation is used only in this function and
> arm64_init_rmi() both of which hold rmm_mutex. The write also doesn't
> use WRITE_ONCE() which makes this look extra dodgy.
> 
>  * The other two have some minor justification because we have the
> functions is_rmm_active()/is_rmi_available() which use READ_ONCE() and
> hence pair with WRITE_ONCE() when setting. Although AFAICT those
> WRITE_ONCE() calls are protected by rmm_mutex (they are set in the
> rmm_do_active() call below), so there's no actual need for the
> READ_ONCE() here. My preference would be to switch to the helpers rather
> than encode the READ_ONCE here.

nit:
KVM now checks the return value of rmm_activate() rather than calling
is_rmi_available(). Are there any other callers planned? If not, could
we drop the exported accessor?

Thanks,
Kohei

