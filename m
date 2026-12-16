Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A42606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 04:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cQ8n0ma0;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FUt8xRdp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QmwJ45rWtU20HvP22oW72BMexf6BLID9uThnVZwJLA4=; b=cQ8n0ma0B79AhKF0+W6RyOIJYb
	TVOVlMoMbcmTj8psTK/6MzJUPokIMQOTUssZiR7S8Jyu/KygdtNBepNozN7VlIDwi9JRYARtcKKaZ
	Ob7PsQDi01btMThbxCA99tQ4AEckPFUa/vqF+kLuGLobw2ekivB6nJLSF84oJXRgE+P+CUlOKZWmf
	1yGlbMkH1ac6rCp0PYww8qZTf9J1gT2stvMFMmhKrsujWrSZvEBXlN9YgbwSa0ysk6vlFi/g7S/Cy
	XJL8S74cbysmiNvYEZ4WRIT3Ye9mKL8eEFTpZ7HUMcXnqIqKnoep9h7M30lGc8RZoBPO2z1ad4fCz
	gqyr8uOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgC2-0000000CLJJ-3L2u;
	Wed, 16 Dec 2026 04:00:42 +0000
Received: from mgamail.intel.com ([192.198.163.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgBz-0000000CLIG-1RPB
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 04:00:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797393640; x=1828929640;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=QmwJ45rWtU20HvP22oW72BMexf6BLID9uThnVZwJLA4=;
  b=FUt8xRdpNl1CU1YKwAYu68Zytfrnwr+wWvnW9eEwS9i5uKbXgPz/cdXO
   CblWZFVhcKkcU/nQn0fj53Ig20q0n8mH6/QR1hCKnQUCZnlV0RQrhihPD
   1cohHB/ddYgshPHVmq93eCOHh7DWGvglMpGE2tHkH5BkPrreOnBdEksfD
   wZw2Wf14omzahQFES34UZ9GVDO+syIEO0UE7/hA5PTOMhh5NEHYSU90bt
   MW6iwoU/zc5RkFzCz+D7ee0/PA2CUULDoA/MBJcA8IpJcqkqUHFFdsRwv
   cC915iRRrNDk5FaO/iewcAVZUlIDA0wcGTinDRAklPpdB6alYjPk3x+l5
   A==;
X-CSE-ConnectionGUID: uF47j6QjTNC65VUp0DTVGQ==
X-CSE-MsgGUID: oIWk2XIERZyBVvmaoZGnXw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6440266"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6440266"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 20:00:39 -0800
X-CSE-ConnectionGUID: w///ToH2Qj+uqHKHKEW0Iw==
X-CSE-MsgGUID: mCIu1bQkTyy3E7lwNxxsoQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="18857358"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa012.fm.intel.com with ESMTP; 15 Dec 2026 20:00:34 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdgBr-00000000KKZ-0vdG;
	Wed, 16 Dec 2026 04:00:31 +0000
Date: Wed, 16 Dec 2026 12:00:08 +0800
From: kernel test robot <lkp@intel.com>
To: Daniel Thompson <daniel@riscstar.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	James Hilliard <james.hilliard1@gmail.com>,
	Russell King <linux@armlinux.org.uk>
Cc: oe-kbuild-all@lists.linux.dev, netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Daniel Thompson <daniel@riscstar.com>,
	Alex Elder <elder@kernel.org>
Subject: Re: [PATCH net-next 4/8] net: stmmac: add strict priority dcbnl
 support
Message-ID: <20261216115406.e2V4n6VI-lkp@intel.com>
References: <20261209-stmmac-xgmac3-dcbnl-v1-4-f3b1ba984b65@riscstar.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-stmmac-xgmac3-dcbnl-v1-4-f3b1ba984b65@riscstar.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_200039_420260_4E26ED0B 
X-CRM114-Status: GOOD (  14.25  )
X-Spam-Score: -5.9 (-----)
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Daniel,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 32f501970f1d0449b2f30e037de77afc8adc0689]

url:    https://github.com/intel-lab-lkp/linux/commits/Daniel-Thompson/net-stmmac-reset-priority-when-a-VLAN-flow-is-deleted/20261209-121806
base:   32f501970f1d0449b2f30e037de77afc8adc0689
patch link:    https://lore.kernel.org/r/20261209-stmmac-xgmac3-dcbnl-v1-4-f3b1ba984b65%40riscstar.com
patch subject: [PATCH net-next 4/8] net: stmmac: add strict priority dcbnl support
config: x86_64-rhel-9.4-bpf (https://download.01.org/0day-ci/archive/20261216/20261216115406.e2V4n6VI-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216115406.e2V4n6VI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216115406.e2V4n6VI-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c: In function 'stmmac_ieee_setets':
>> drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c:96:22: warning: variable 'old_real_num_tx_queues' set but not used [-Wunused-but-set-variable]
      96 |         unsigned int old_real_num_tx_queues;
         |                      ^~~~~~~~~~~~~~~~~~~~~~


vim +/old_real_num_tx_queues +96 drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c

    92	
    93	static int stmmac_ieee_setets(struct net_device *ndev, struct ieee_ets *ets)
    94	{
    95		struct stmmac_priv *priv = netdev_priv(ndev);
  > 96		unsigned int old_real_num_tx_queues;
    97		struct ieee_ets old_settings;
    98		int old_num_tc;
    99		int num_tc;
   100		int err;
   101		int i;
   102	
   103		/* Refuse setets if there is an active qdisc */
   104		if (priv->xmit_qdisc.enabled || (priv->est && priv->est->enable))
   105			return -EBUSY;
   106	
   107		/* Refuse setets if the platform data included AVB queues (there is
   108		 * no logic in this function to support peaceful co-existence)
   109		 */
   110		for (i = 0; i < priv->plat->tx_queues_to_use; i++)
   111			if (priv->plat->tx_queues_cfg[i].mode_to_use != MTL_QUEUE_DCB)
   112				return -EOPNOTSUPP;
   113		for (i = 0; i < priv->plat->rx_queues_to_use; i++)
   114			if (priv->plat->rx_queues_cfg[i].mode_to_use != MTL_QUEUE_DCB)
   115				return -EOPNOTSUPP;
   116	
   117		/* Every priority must map to a traffic class */
   118		if (!stmmac_dcb_ets_configured(ets->prio_tc))
   119			return -EINVAL;
   120	
   121		num_tc = stmmac_dcb_num_tc(ets->prio_tc);
   122	
   123		if (num_tc > min(priv->plat->tx_queues_to_use,
   124				 priv->plat->rx_queues_to_use))
   125			return -EINVAL;
   126	
   127		/* For now, only strict prioritization is supported */
   128		for (i = 0; i < num_tc; i++)
   129			if (ets->tc_tsa[i] != IEEE_8021QAZ_TSA_STRICT)
   130				return -EOPNOTSUPP;
   131	
   132		/* Save the previous configuration for the unwind */
   133		old_settings = priv->dcbnl_settings;
   134		old_num_tc = netdev_get_num_tc(ndev);
   135		old_real_num_tx_queues = ndev->real_num_tx_queues;
   136	
   137		priv->dcbnl_settings = *ets;
   138	
   139		err = netdev_set_num_tc(ndev, num_tc);
   140		if (err)
   141			goto err_unwind;
   142	
   143		stmmac_dcb_update_netdev(priv);
   144	
   145		err = netif_set_real_num_tx_queues(ndev,
   146						   priv->plat->tx_queues_to_use);
   147		if (err)
   148			goto err_unwind;
   149	
   150		stmmac_mac_reinit_tx_queues_prio(priv);
   151		stmmac_mac_config_rx_queues_prio(priv, -1);
   152		stmmac_fpe_map_preemption_class(priv, ndev, NULL, 0);
   153	
   154		return 0;
   155	
   156	err_unwind:
   157		priv->dcbnl_settings = old_settings;
   158		netdev_set_num_tc(ndev, old_num_tc);
   159		stmmac_dcb_update_netdev(priv);
   160	
   161		return err;
   162	}
   163	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

