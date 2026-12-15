Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB76606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 06:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WpXox3el;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rQjPq2U0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yECBi3/nNuIQG2nauoFb+mOIDJnbEN6oc6cBDY638vw=; b=WpXox3elJSIpgxvdrTqDBe6Kjw
	Qp6VFlRquJqkusMvhpB7GlvJa/gWp+qgwrZaCDsqzHTd9BqNrm9SCNrxlBFG0QOEtwN3qjnJhvm2a
	XryzgkRQqwf8dgPJZDVKw9yH/PeAFIZzAfrPoDZzXUyb/G/opA1gf40ViAVNfCqMcZEc0eLXR/mro
	yAYPME4ghtyjOBc/Us6CPEQif6pyDVsW7tEfLkyU7QAGFVhimmTvUcuE097nLYNh9nDqHZ6C/iKq7
	JEYewwkCfzzvPUMzHIB8Rpp9w78m8ehBOuZpZvAOTYgCCQBp/mqB629Z9v7y1qvNuUzO9vGPE9cue
	W+o2nlkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMSh-00000009kZg-2ypf;
	Tue, 15 Dec 2026 06:56:35 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMSg-00000009kZT-1Sb7;
	Tue, 15 Dec 2026 06:56:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E3C3642487;
	Tue, 15 Dec 2026 06:56:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F1F41F00936;
	Tue, 15 Dec 2026 06:56:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797317792;
	bh=yECBi3/nNuIQG2nauoFb+mOIDJnbEN6oc6cBDY638vw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=rQjPq2U0EgLLRhYF5A8gjvs59uovbbFWfpj2GXuklnx3ThzIHYOEtDUfyi8+y4iS0
	 DtrOid+YJEmPhGs8hnKXN7giddRUeXy8jHIFlA/VBSpLP6TIzzuv7MjTRwbcHerC0w
	 y61/s8Dx5FlWmTAVUCtmvC+TDnPsqxTajNl10+7U=
Date: Tue, 15 Dec 2026 07:55:32 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: Frank Li <Frank.Li@nxp.com>, Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Peter Griffin <peter.griffin@linaro.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Heiko Stuebner <heiko@sntech.de>,
	Tejas Narendra Joglekar <Tejas.Joglekar@synopsys.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>,
	"linux-samsung-soc@vger.kernel.org" <linux-samsung-soc@vger.kernel.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	"linux-rockchip@lists.infradead.org" <linux-rockchip@lists.infradead.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
	=?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Neal Gompa <neal@gompa.dev>, Xu Yang <xu.yang_2@nxp.com>,
	"asahi@lists.linux.dev" <asahi@lists.linux.dev>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>,
	Fabio Estevam <festevam@gmail.com>,
	Marek Vasut <marex@nabladev.com>,
	Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Subject: Re: [PATCH v4] usb: dwc3: Allow glue drivers to override all
 dwc3_properties
Message-ID: <2026121524-zebra-bullfight-70ba@gregkh>
References: <81a4efa20537f9e134a82d4664acdca73528b8bb.1797296827.git.Thinh.Nguyen@synopsys.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <81a4efa20537f9e134a82d4664acdca73528b8bb.1797296827.git.Thinh.Nguyen@synopsys.com>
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 01:11:14AM +0000, Thinh Nguyen wrote:
> struct dwc3_properties holds all glue-overridable properties, but glue
> drivers can only set needs_full_reinit, skip_phy_init and
> gsbuscfg0_reqinfo.
> 
> Replace the properties value in struct dwc3_probe_data with a
> fixup_properties() hook. The core calls it after reading the DT
> properties, so glue drivers can set properties that DT does not
> provide, or override DT values, including clearing them, to correct
> broken SoC settings. Convert imx, ls1028a and qcom to the hook.
> 
> Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
> Tested-by: Xu Yang <xu.yang_2@nxp.com> # dwc3-imx.c
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Acked-by: Sven Peter <sven@kernel.org>
> Tested-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> Reviewed-by: André Draszik <andre.draszik@linaro.org>
> Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>
> ---
>  Changes in v4:
>  - Rebase on Greg's latest usb-testing branch
>  - Remove DWC3_DEFAULT_PROPERTIES from the new stm32mp25 glue in
>    dwc3-generic-plat, which was merged after v3 and broke the build
>  - Mention skip_phy_init in the commit message
>  - Collect tags
>  - Link to v3: https://lore.kernel.org/linux-usb/a032dea1c7ffd863af1480c763466f8b127f830c.1797040684.git.Thinh.Nguyen@synopsys.com/

Yeah, that worked!

